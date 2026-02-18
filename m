From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fmodstudio: init at 2.03.14
Date: Wed, 18 Feb 2026 17:48:27 +0000
Message-ID: <491823.patch.fe4838459f98@nixpkgs.nixlore.dev>
In-Reply-To: <491823@nixpkgs.nixlore.dev>
References: <491823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491823/commits/fe4838459f98f186f31f67c8eeac6629be75b529
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fm/fmodstudio/deepbind-shim-hook.nix      | 35 +++++++
 .../fm/fmodstudio/deepbind-shim-hook.sh       | 58 ++++++++++++
 pkgs/by-name/fm/fmodstudio/deepbind-shim.c.in | 12 +++
 pkgs/by-name/fm/fmodstudio/package.nix        | 94 +++++++++++++++++++
 4 files changed, 199 insertions(+)
 create mode 100644 pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.nix
 create mode 100644 pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.sh
 create mode 100644 pkgs/by-name/fm/fmodstudio/deepbind-shim.c.in
 create mode 100644 pkgs/by-name/fm/fmodstudio/package.nix

diff --git a/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.nix b/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.nix
new file mode 100644
index 000000000000..fa7958c45412
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  makeSetupHook,
+}:
+
+makeSetupHook {
+  name = "deepbind-shim-hook";
+  substitutions = {
+    shimTemplate = ./deepbind-shim.c.in;
+  };
+  meta = {
+    description = "Compile and inject a shim that adds RTLD_DEEPBIND to dlopen() calls for specified libraries using LD_PRELOAD";
+    longDescription = ''
+      Solves symbol interposition crashes when a proprietary shared library
+      (e.g. libfsbvorbis) statically bundles a common library (e.g. libvorbis)
+      but exports the same symbols. If another copy of that library is loaded
+      in the same process (e.g. via qtwebengine -> ffmpeg -> libvorbis), the
+      dynamic linker resolves the bundled library's internal calls to the
+      system copy, causing ABI mismatches and segfaults.
+
+      Usage:
+        nativeBuildInputs = [ deepbindShimHook ];
+        deepbindLibraries = [ "libfsbvorbis" ];
+
+      The hook compiles a small C shim during preFixup and automatically
+      injects it into the active wrapping mechanism (wrapQtAppsHook,
+      wrapGAppsHook, or makeWrapper).
+
+      RTLD_DEEPBIND has no ELF DT_FLAGS_1 equivalent. It can only be applied at
+      dlopen() time, which is why a shim is necessary.
+    '';
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ilkecan ];
+  };
+} ./deepbind-shim-hook.sh
diff --git a/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.sh b/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.sh
new file mode 100644
index 000000000000..08d80e802e48
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/deepbind-shim-hook.sh
@@ -0,0 +1,58 @@
+# Compile and inject a shim that adds RTLD_DEEPBIND to dlopen() calls for
+# specified libraries using LD_PRELOAD.
+
+deepbindShimHook() {
+    echo "Executing deepbindShimHook"
+    # Validate that deepbindShimLibraries is set and non-empty.
+    if [[ -z "${deepbindShimLibraries:-}" ]]; then
+        echo "Error: 'deepbindShimLibraries' must be set when using deepbindShimHook."
+        return 1
+    fi
+
+    # Build the C condition expression from the space-separated library list.
+    local checks=""
+    for lib in $deepbindShimLibraries; do
+        if [[ -n "$checks" ]]; then
+            checks+=" || "
+        fi
+        checks+="strstr(filename, \"$lib\")"
+    done
+
+    # Generate and compile the shim.
+    local shimSrc
+    shimSrc=$(mktemp "${TMPDIR:-/tmp}/deepbind-shim-XXXXXX.c")
+    sed "s|@DEEPBIND_CHECKS@|$checks|" @shimTemplate@ > "$shimSrc"
+
+    mkdir -p "$out/lib"
+    local shimPath="$out/lib/deepbind-shim.so"
+    $CC -shared -fPIC -o "$shimPath" "$shimSrc"
+    rm -f "$shimSrc"
+
+    # Auto-inject LD_PRELOAD into the first available wrapping mechanism.
+    #
+    # Detection order (highest to lowest priority):
+    #   1. wrapQtAppsHook -> qtWrapperArgs    (registered via fixupOutputHooks)
+    #   2. wrapGAppsHook  -> gappsWrapperArgs (registered via fixupOutputHooks)
+    #   3. makeWrapper    -> makeWrapperArgs  (fallback; user must call wrapProgram)
+    #
+    # wrapQtAppsHook and wrapGAppsHook both register functions that run during
+    # fixupOutputHooks, which executes after preFixupHooks. So any args we
+    # append here will be picked up when wrapping actually happens.
+    if declare -p qtWrapperArgs &>/dev/null; then
+        qtWrapperArgs+=(--prefix LD_PRELOAD : "$shimPath")
+        echo "injected LD_PRELOAD into qtWrapperArgs"
+    elif declare -p gappsWrapperArgs &>/dev/null; then
+        gappsWrapperArgs+=(--prefix LD_PRELOAD : "$shimPath")
+        echo "injected LD_PRELOAD into gappsWrapperArgs"
+    elif declare -p makeWrapperArgs &>/dev/null; then
+        makeWrapperArgs+=(--prefix LD_PRELOAD : "$shimPath")
+        echo "injected LD_PRELOAD into makeWrapperArgs"
+    else
+        echo "Error: no wrapping mechanism detected to inject the shim."
+        echo "  Add wrapQtAppsHook, wrapGAppsHook, or makeWrapper to nativeBuildInputs"
+        return 1
+    fi
+    echo "Finished deepbindShimHook"
+}
+
+preFixupHooks+=(deepbindShimHook)
diff --git a/pkgs/by-name/fm/fmodstudio/deepbind-shim.c.in b/pkgs/by-name/fm/fmodstudio/deepbind-shim.c.in
new file mode 100644
index 000000000000..ea97e6fd6486
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/deepbind-shim.c.in
@@ -0,0 +1,12 @@
+#define _GNU_SOURCE
+#include <dlfcn.h>
+#include <string.h>
+
+void *dlopen(const char *filename, int flags) {
+    static void *(*real_dlopen)(const char *, int) = NULL;
+    if (!real_dlopen)
+        real_dlopen = dlsym(RTLD_NEXT, "dlopen");
+    if (filename && (@DEEPBIND_CHECKS@))
+        flags |= RTLD_DEEPBIND;
+    return real_dlopen(filename, flags);
+}
diff --git a/pkgs/by-name/fm/fmodstudio/package.nix b/pkgs/by-name/fm/fmodstudio/package.nix
new file mode 100644
index 000000000000..500ffff03bd4
--- /dev/null
+++ b/pkgs/by-name/fm/fmodstudio/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  callPackage,
+  autoPatchelfHook,
+  dpkg,
+  kdePackages,
+  libgcc,
+  qt6,
+  wrapGAppsHook3,
+  requireFile,
+  icu56,
+}:
+
+let
+  debSystem =
+    {
+      x86_64-linux = "linux64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system ${stdenv.hostPlatform.system}");
+
+  deepbindShimHook = callPackage ./deepbind-shim-hook.nix { };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fmodstudio";
+  version = "2.03.14";
+
+  src = requireFile {
+    url = "https://www.fmod.com/download#fmodstudio";
+    name = "fmodstudio${lib.replaceString "." "" finalAttrs.version}${debSystem}-installer.deb";
+    hash = "sha256-nmqJMxQj0/ups9bGWpGDYYoXIo2MRw//t3jm1QKcTTw=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    deepbindShimHook
+    dpkg
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    kdePackages.qtbase
+    kdePackages.qtwebengine
+    libgcc.lib
+    icu56
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    for exe in fmodstudio fmodstudiocl; do
+      install -Dm755 opt/fmodstudio/$exe $out/share/fmodstudio/$exe
+      ln -s $out/share/fmodstudio/$exe $out/bin/$exe
+    done
+
+    install -Dm755 -t $out/lib opt/fmodstudio/lib/{libstudio.so,libfsbvorbis.so}
+
+    cp -r -t $out/share/fmodstudio opt/fmodstudio/{Plugins,Scripts,documentation,examples,extras}
+
+    cp -r -t $out/share usr/share/*
+    substituteInPlace $out/share/applications/fmodstudio.desktop \
+      --replace-fail /opt/fmodstudio/ $out/bin/
+
+    runHook postInstall
+  '';
+
+  dontWrapGApps = true;
+  deepbindShimLibraries = [
+    "libfsbvorbis"
+  ];
+
+  preFixup = ''
+    qtWrapperArgs+=(
+      "''${gappsWrapperArgs[@]}"
+      --prefix LD_LIBRARY_PATH : "$out/lib"
+    )
+  '';
+
+  meta = {
+    description = "Desktop application for creation of adaptive audio";
+    homepage = "https://www.fmod.com";
+    changelog = "https://www.fmod.com/docs/${lib.versions.majorMinor finalAttrs.version}/studio/welcome-to-fmod-studio-revision-history.html";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "fmodstudio";
+    maintainers = with lib.maintainers; [ ilkecan ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
