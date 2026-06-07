From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] parsec-bin: migrate to by-name
Date: Sun, 07 Jun 2026 23:08:21 +0000
Message-ID: <529310.patch.bfdab41d8376@nixpkgs.nixlore.dev>
In-Reply-To: <529310@nixpkgs.nixlore.dev>
References: <529310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529310/commits/bfdab41d8376d4bb9ee5f0a90d929505b2b78556
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/parsec/bin.nix  | 123 -------------------------
 pkgs/by-name/pa/parsec-bin/package.nix | 123 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |   2 -
 3 files changed, 123 insertions(+), 125 deletions(-)
 delete mode 100644 pkgs/applications/misc/parsec/bin.nix
 create mode 100644 pkgs/by-name/pa/parsec-bin/package.nix

diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
deleted file mode 100644
index c483c5bb6488..000000000000
--- a/pkgs/applications/misc/parsec/bin.nix
+++ /dev/null
@@ -1,123 +0,0 @@
-{
-  stdenvNoCC,
-  stdenv,
-  lib,
-  dpkg,
-  autoPatchelfHook,
-  makeWrapper,
-  fetchurl,
-  alsa-lib,
-  openssl,
-  udev,
-  libglvnd,
-  libx11,
-  libxcursor,
-  libxi,
-  libxrandr,
-  libxfixes,
-  libpulseaudio,
-  libva,
-  ffmpeg_7,
-  libpng,
-  libjpeg8,
-  curl,
-  vulkan-loader,
-  zenity,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "parsec-bin";
-  version = "150_97c";
-
-  src = fetchurl {
-    url = "https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb";
-    sha256 = "sha256-8Wkbo6l1NGBPX2QMJszq+u9nLM96tu7WYRTQq6/CzM8=";
-  };
-
-  nativeBuildInputs = [
-    dpkg
-    autoPatchelfHook
-    makeWrapper
-  ];
-
-  buildInputs = [
-    stdenv.cc.cc # libstdc++
-    libglvnd
-    libx11
-  ];
-
-  runtimeDependenciesPath = lib.makeLibraryPath [
-    stdenv.cc.cc
-    libglvnd
-    openssl
-    udev
-    alsa-lib
-    libpulseaudio
-    libva
-    ffmpeg_7
-    libpng
-    libjpeg8
-    curl
-    libx11
-    libxcursor
-    libxi
-    libxrandr
-    libxfixes
-    vulkan-loader
-  ];
-
-  binPath = lib.makeBinPath [
-    zenity
-  ];
-
-  prepareParsec = ''
-    if [[ ! -e "$HOME/.parsec/appdata.json" ]]; then
-      mkdir -p "$HOME/.parsec"
-      cp --no-preserve=mode,ownership,timestamps ${placeholder "out"}/share/parsec/skel/* "$HOME/.parsec/"
-    fi
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir $out
-    mv usr/* $out
-
-    wrapProgram $out/bin/parsecd \
-      --prefix PATH : "$binPath" \
-      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
-      --run "$prepareParsec"
-
-    substituteInPlace $out/share/applications/parsecd.desktop \
-      --replace "/usr/bin/parsecd" "parsecd" \
-      --replace "/usr/share/icons" "${placeholder "out"}/share/icons"
-
-    runHook postInstall
-  '';
-
-  # Only the main binary needs to be patched, the wrapper script handles
-  # everything else. The libraries in `share/parsec/skel` would otherwise
-  # contain dangling references when copied out of the nix store.
-  dontAutoPatchelf = true;
-
-  fixupPhase = ''
-    runHook preFixup
-
-    autoPatchelf $out/bin
-
-    runHook postFixup
-  '';
-
-  meta = {
-    homepage = "https://parsec.app/";
-    changelog = "https://parsec.app/changelog";
-    description = "Remote streaming service client";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      arcnmx
-      pabloaul
-    ];
-    platforms = lib.platforms.linux;
-    mainProgram = "parsecd";
-  };
-}
diff --git a/pkgs/by-name/pa/parsec-bin/package.nix b/pkgs/by-name/pa/parsec-bin/package.nix
new file mode 100644
index 000000000000..05663920b9a2
--- /dev/null
+++ b/pkgs/by-name/pa/parsec-bin/package.nix
@@ -0,0 +1,123 @@
+{
+  stdenvNoCC,
+  stdenv,
+  lib,
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+  fetchurl,
+  alsa-lib,
+  openssl,
+  udev,
+  libglvnd,
+  libx11,
+  libxcursor,
+  libxi,
+  libxrandr,
+  libxfixes,
+  libpulseaudio,
+  libva,
+  ffmpeg_7,
+  libpng,
+  libjpeg8,
+  curl,
+  vulkan-loader,
+  zenity,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "parsec-bin";
+  version = "150_97c";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20250226223019/https://builds.parsec.app/package/parsec-linux.deb";
+    hash = "sha256-8Wkbo6l1NGBPX2QMJszq+u9nLM96tu7WYRTQq6/CzM8=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc # libstdc++
+    libglvnd
+    libx11
+  ];
+
+  runtimeDependenciesPath = lib.makeLibraryPath [
+    stdenv.cc.cc
+    libglvnd
+    openssl
+    udev
+    alsa-lib
+    libpulseaudio
+    libva
+    ffmpeg_7
+    libpng
+    libjpeg8
+    curl
+    libx11
+    libxcursor
+    libxi
+    libxrandr
+    libxfixes
+    vulkan-loader
+  ];
+
+  binPath = lib.makeBinPath [
+    zenity
+  ];
+
+  prepareParsec = ''
+    if [[ ! -e "$HOME/.parsec/appdata.json" ]]; then
+      mkdir -p "$HOME/.parsec"
+      cp --no-preserve=mode,ownership,timestamps ${placeholder "out"}/share/parsec/skel/* "$HOME/.parsec/"
+    fi
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv usr/* $out
+
+    wrapProgram $out/bin/parsecd \
+      --prefix PATH : "$binPath" \
+      --prefix LD_LIBRARY_PATH : "$runtimeDependenciesPath" \
+      --run "$prepareParsec"
+
+    substituteInPlace $out/share/applications/parsecd.desktop \
+      --replace "/usr/bin/parsecd" "parsecd" \
+      --replace "/usr/share/icons" "${placeholder "out"}/share/icons"
+
+    runHook postInstall
+  '';
+
+  # Only the main binary needs to be patched, the wrapper script handles
+  # everything else. The libraries in `share/parsec/skel` would otherwise
+  # contain dangling references when copied out of the nix store.
+  dontAutoPatchelf = true;
+
+  fixupPhase = ''
+    runHook preFixup
+
+    autoPatchelf $out/bin
+
+    runHook postFixup
+  '';
+
+  meta = {
+    homepage = "https://parsec.app/";
+    changelog = "https://parsec.app/changelog";
+    description = "Remote streaming service client";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      arcnmx
+      pabloaul
+    ];
+    platforms = lib.platforms.linux;
+    mainProgram = "parsecd";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6f4e9af917c7..cc4510c6f1be 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9538,8 +9538,6 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  parsec-bin = callPackage ../applications/misc/parsec/bin.nix { };
-
   pdfpc = callPackage ../applications/misc/pdfpc {
     inherit (gst_all_1)
       gstreamer
