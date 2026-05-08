From: "repparw" <ubritos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tasks-org: init at 15.14.2
Date: Fri, 08 May 2026 23:51:55 +0000
Message-ID: <518221.patch.8588739a76d0@nixpkgs.nixlore.dev>
In-Reply-To: <518221@nixpkgs.nixlore.dev>
References: <518221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518221/commits/8588739a76d05a22880ee366ebdbbef49942d6b8
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: opencode (deepseek-v4-flash-free)
Assisted-by: ChatGPT (GPT-6)
Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ta/tasks-org/package.nix | 94 +++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/ta/tasks-org/package.nix

diff --git a/pkgs/by-name/ta/tasks-org/package.nix b/pkgs/by-name/ta/tasks-org/package.nix
new file mode 100644
index 000000000000..79211adb08fc
--- /dev/null
+++ b/pkgs/by-name/ta/tasks-org/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeWrapper,
+  zlib,
+  libgcc,
+  libGL,
+  fontconfig,
+  freetype,
+  wayland,
+  alsa-lib,
+  libx11,
+  libxext,
+  libxrender,
+  libxtst,
+  libxi,
+  glib,
+  libxkbcommon,
+  dbus,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tasks-org";
+  version = "15.14.2";
+
+  src = fetchurl {
+    url = "https://github.com/tasks/tasks/releases/download/${version}/tasks-org-${version}-linux-amd64.tar.gz";
+    hash = "sha256-LebX75/bnlQhwuMABK2fosf/u7svBX/V7zGQopg678w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    zlib
+    libgcc
+    stdenv.cc.cc.lib
+    libGL
+    fontconfig
+    freetype
+    wayland
+    alsa-lib
+    libx11
+    libxext
+    libxrender
+    libxtst
+    libxi
+    glib
+    libxkbcommon
+  ];
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/share
+
+    cp -r tasks-org-${version}/bin/tasks-org $out/bin/
+    cp -r tasks-org-${version}/lib/* $out/lib/
+    cp -r tasks-org-${version}/share/* $out/share/
+
+    # Fix hardcoded path in desktop entry
+    substituteInPlace $out/share/applications/org.tasks.desktop \
+      --replace-fail "/usr/lib/tasksorg-llc/tasks-org/bin/tasks-org" "$out/bin/tasks-org"
+
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/tasks-org \
+      --prefix LD_LIBRARY_PATH : "$out/lib/runtime/lib:$out/lib/runtime/lib/server:${lib.makeLibraryPath [ dbus ]}"
+  '';
+
+  meta = {
+    description = "Tasks.org - Astrid Tasks successor, task management app";
+    homepage = "https://tasks.org";
+    license = lib.licenses.gpl3Only;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "tasks-org";
+  };
+}
