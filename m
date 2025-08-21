From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] kodelife: move to by-name
Date: Thu, 21 Aug 2025 08:34:00 +0000
Message-ID: <435514.patch.8af8eba291ab@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/8af8eba291ab1cc0742f0588905d13b737f87c2f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/kodelife/default.nix             | 116 ------------------
 pkgs/applications/graphics/kodelife/update.sh |  54 --------
 pkgs/by-name/ko/kodelife/package.nix          | 115 +++++++++++++++++
 pkgs/by-name/ko/kodelife/update.sh            |  54 ++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 169 insertions(+), 174 deletions(-)
 delete mode 100644 pkgs/applications/graphics/kodelife/default.nix
 delete mode 100755 pkgs/applications/graphics/kodelife/update.sh
 create mode 100644 pkgs/by-name/ko/kodelife/package.nix
 create mode 100755 pkgs/by-name/ko/kodelife/update.sh

diff --git a/pkgs/applications/graphics/kodelife/default.nix b/pkgs/applications/graphics/kodelife/default.nix
deleted file mode 100644
index 10acce631f6d..000000000000
--- a/pkgs/applications/graphics/kodelife/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  autoPatchelfHook,
-  dpkg,
-  alsa-lib,
-  curl,
-  avahi,
-  gstreamer,
-  gst-plugins-base,
-  libxcb,
-  libX11,
-  libXcursor,
-  libXext,
-  libXi,
-  libXinerama,
-  libXrandr,
-  libXrender,
-  libXxf86vm,
-  libglvnd,
-  zenity,
-}:
-
-let
-  runLibDeps = [
-    curl
-    avahi
-    libxcb
-    libX11
-    libXcursor
-    libXext
-    libXi
-    libXinerama
-    libXrandr
-    libXrender
-    libXxf86vm
-    libglvnd
-  ];
-
-  runBinDeps = [
-    zenity
-  ];
-in
-
-stdenv.mkDerivation rec {
-  pname = "kodelife";
-  version = "1.1.0.173";
-
-  suffix =
-    {
-      aarch64-linux = "linux-arm64";
-      armv7l-linux = "linux-armhf";
-      x86_64-linux = "linux-x64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  src = fetchurl {
-    url = "https://hexler.net/pub/${pname}/${pname}-${version}-${suffix}.deb";
-    hash =
-      {
-        aarch64-linux = "sha256-WPUWvgVZR+2Dg4zpk+iUemMBGlGBDtaGkUGrWuF5LBs=";
-        armv7l-linux = "sha256-tOPqP40e0JrXg92OluMZrurWHXZavGwTkJiNN1IFVEE=";
-        x86_64-linux = "sha256-ZA8BlUtKaiSnXGncYwb2BbhBlULuGz7SWuXL0RAgQLI=";
-      }
-      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    makeWrapper
-    autoPatchelfHook
-    dpkg
-  ];
-
-  buildInputs = [
-    (lib.getLib stdenv.cc.cc)
-    alsa-lib
-    gstreamer
-    gst-plugins-base
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out
-    cp -r usr/share $out/share
-
-    mkdir -p $out/bin
-    cp opt/kodelife/KodeLife $out/bin/KodeLife
-
-    wrapProgram $out/bin/KodeLife \
-      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runLibDeps} \
-      --prefix PATH : ${lib.makeBinPath runBinDeps}
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = with lib; {
-    homepage = "https://hexler.net/kodelife";
-    description = "Real-time GPU shader editor";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
-    maintainers = with maintainers; [ prusnak ];
-    platforms = [
-      "aarch64-linux"
-      "armv7l-linux"
-      "x86_64-linux"
-    ];
-    mainProgram = "KodeLife";
-  };
-}
diff --git a/pkgs/applications/graphics/kodelife/update.sh b/pkgs/applications/graphics/kodelife/update.sh
deleted file mode 100755
index 992f7c2bf434..000000000000
--- a/pkgs/applications/graphics/kodelife/update.sh
+++ /dev/null
@@ -1,54 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p nix curl libxml2 jq
-
-set -euo pipefail
-
-nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"
-
-attr="${UPDATE_NIX_ATTR_PATH:-kodelife}"
-version="$(curl -sSL https://hexler.net/kodelife/appcast/linux | xmllint --xpath '/rss/channel/item/enclosure/@*[local-name()="version"]' - | cut -d= -f2- | tr -d '"' | head -n1)"
-
-narhash() {
-    nix --extra-experimental-features nix-command store prefetch-file --json "$url" | jq -r .hash
-}
-
-nixeval() {
-    if [ "$#" -ge 2 ]; then
-        systemargs=(--argstr system "$2")
-    else
-        systemargs=()
-    fi
-
-    nix --extra-experimental-features nix-command eval --json --impure "${systemargs[@]}" -f "$nixpkgs" "$1" | jq -r .
-}
-
-findpath() {
-    path="$(nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1.meta.position" | jq -r . | cut -d: -f1)"
-    outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "builtins.fetchGit \"$nixpkgs\"")"
-
-    if [ -n "$outpath" ]; then
-        path="${path/$(echo "$outpath" | jq -r .)/$nixpkgs}"
-    fi
-
-    echo "$path"
-}
-
-oldversion="${UPDATE_NIX_OLD_VERSION:-$(nixeval "$attr".version)}"
-
-pkgpath="$(findpath "$attr")"
-
-if [ "$version" = "$oldversion" ]; then
-    echo 'update.sh: New version same as old version, nothing to do.'
-    exit 0
-fi
-
-sed -i -e "/version\s*=/ s|\"$oldversion\"|\"$version\"|" "$pkgpath"
-
-for system in aarch64-linux armv7l-linux x86_64-linux; do
-    url="$(nixeval "$attr".src.url "$system")"
-
-    curhash="$(nixeval "$attr".src.outputHash "$system")"
-    newhash="$(narhash "$url")"
-
-    sed -i -e "s|\"$curhash\"|\"$newhash\"|" "$pkgpath"
-done
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
new file mode 100644
index 000000000000..029f64b67365
--- /dev/null
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeWrapper,
+  autoPatchelfHook,
+  dpkg,
+  alsa-lib,
+  curl,
+  avahi,
+  gst_all_1,
+  libxcb,
+  libX11,
+  libXcursor,
+  libXext,
+  libXi,
+  libXinerama,
+  libXrandr,
+  libXrender,
+  libXxf86vm,
+  libglvnd,
+  zenity,
+}:
+
+let
+  runLibDeps = [
+    curl
+    avahi
+    libxcb
+    libX11
+    libXcursor
+    libXext
+    libXi
+    libXinerama
+    libXrandr
+    libXrender
+    libXxf86vm
+    libglvnd
+  ];
+
+  runBinDeps = [
+    zenity
+  ];
+in
+
+stdenv.mkDerivation rec {
+  pname = "kodelife";
+  version = "1.1.0.173";
+
+  suffix =
+    {
+      aarch64-linux = "linux-arm64";
+      armv7l-linux = "linux-armhf";
+      x86_64-linux = "linux-x64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  src = fetchurl {
+    url = "https://hexler.net/pub/${pname}/${pname}-${version}-${suffix}.deb";
+    hash =
+      {
+        aarch64-linux = "sha256-WPUWvgVZR+2Dg4zpk+iUemMBGlGBDtaGkUGrWuF5LBs=";
+        armv7l-linux = "sha256-tOPqP40e0JrXg92OluMZrurWHXZavGwTkJiNN1IFVEE=";
+        x86_64-linux = "sha256-ZA8BlUtKaiSnXGncYwb2BbhBlULuGz7SWuXL0RAgQLI=";
+      }
+      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    (lib.getLib stdenv.cc.cc)
+    alsa-lib
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out
+    cp -r usr/share $out/share
+
+    mkdir -p $out/bin
+    cp opt/kodelife/KodeLife $out/bin/KodeLife
+
+    wrapProgram $out/bin/KodeLife \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath runLibDeps} \
+      --prefix PATH : ${lib.makeBinPath runBinDeps}
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = with lib; {
+    homepage = "https://hexler.net/kodelife";
+    description = "Real-time GPU shader editor";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = licenses.unfree;
+    maintainers = with maintainers; [ prusnak ];
+    platforms = [
+      "aarch64-linux"
+      "armv7l-linux"
+      "x86_64-linux"
+    ];
+    mainProgram = "KodeLife";
+  };
+}
diff --git a/pkgs/by-name/ko/kodelife/update.sh b/pkgs/by-name/ko/kodelife/update.sh
new file mode 100755
index 000000000000..992f7c2bf434
--- /dev/null
+++ b/pkgs/by-name/ko/kodelife/update.sh
@@ -0,0 +1,54 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nix curl libxml2 jq
+
+set -euo pipefail
+
+nixpkgs="$(git rev-parse --show-toplevel || (printf 'Could not find root of nixpkgs repo\nAre we running from within the nixpkgs git repo?\n' >&2; exit 1))"
+
+attr="${UPDATE_NIX_ATTR_PATH:-kodelife}"
+version="$(curl -sSL https://hexler.net/kodelife/appcast/linux | xmllint --xpath '/rss/channel/item/enclosure/@*[local-name()="version"]' - | cut -d= -f2- | tr -d '"' | head -n1)"
+
+narhash() {
+    nix --extra-experimental-features nix-command store prefetch-file --json "$url" | jq -r .hash
+}
+
+nixeval() {
+    if [ "$#" -ge 2 ]; then
+        systemargs=(--argstr system "$2")
+    else
+        systemargs=()
+    fi
+
+    nix --extra-experimental-features nix-command eval --json --impure "${systemargs[@]}" -f "$nixpkgs" "$1" | jq -r .
+}
+
+findpath() {
+    path="$(nix --extra-experimental-features nix-command eval --json --impure -f "$nixpkgs" "$1.meta.position" | jq -r . | cut -d: -f1)"
+    outpath="$(nix --extra-experimental-features nix-command eval --json --impure --expr "builtins.fetchGit \"$nixpkgs\"")"
+
+    if [ -n "$outpath" ]; then
+        path="${path/$(echo "$outpath" | jq -r .)/$nixpkgs}"
+    fi
+
+    echo "$path"
+}
+
+oldversion="${UPDATE_NIX_OLD_VERSION:-$(nixeval "$attr".version)}"
+
+pkgpath="$(findpath "$attr")"
+
+if [ "$version" = "$oldversion" ]; then
+    echo 'update.sh: New version same as old version, nothing to do.'
+    exit 0
+fi
+
+sed -i -e "/version\s*=/ s|\"$oldversion\"|\"$version\"|" "$pkgpath"
+
+for system in aarch64-linux armv7l-linux x86_64-linux; do
+    url="$(nixeval "$attr".src.url "$system")"
+
+    curhash="$(nixeval "$attr".src.outputHash "$system")"
+    newhash="$(narhash "$url")"
+
+    sed -i -e "s|\"$curhash\"|\"$newhash\"|" "$pkgpath"
+done
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 787d49ac5feb..367831f79480 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16014,10 +16014,6 @@ with pkgs;
 
   wfuzz = with python3Packages; toPythonApplication wfuzz;
 
-  kodelife = callPackage ../applications/graphics/kodelife {
-    inherit (gst_all_1) gstreamer gst-plugins-base;
-  };
-
   sieveshell = with python3.pkgs; toPythonApplication managesieve;
 
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
