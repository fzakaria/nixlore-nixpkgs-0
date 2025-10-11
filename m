From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hpmyroom: drop
Date: Sat, 11 Oct 2025 15:41:15 +0000
Message-ID: <451033.patch.d83f5bf2887b@nixpkgs.nixlore.dev>
In-Reply-To: <451033@nixpkgs.nixlore.dev>
References: <451033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451033/commits/d83f5bf2887b95acfe39effb639b3e9786723ad9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been marked broken for at least a full release cycle.

Dropping per RFC 180.
---
 .../networking/hpmyroom/default.nix           | 97 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 1 insertion(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/networking/hpmyroom/default.nix

diff --git a/pkgs/applications/networking/hpmyroom/default.nix b/pkgs/applications/networking/hpmyroom/default.nix
deleted file mode 100644
index 38bab9d0ce62..000000000000
--- a/pkgs/applications/networking/hpmyroom/default.nix
+++ /dev/null
@@ -1,97 +0,0 @@
-{
-  mkDerivation,
-  stdenv,
-  lib,
-  fetchurl,
-  rpmextract,
-  autoPatchelfHook,
-  libuuid,
-  libXtst,
-  libXfixes,
-  glib,
-  gst_all_1,
-  alsa-lib,
-  freetype,
-  fontconfig,
-  libXext,
-  libGL,
-  libpng,
-  libXScrnSaver,
-  libxcb,
-  xorg,
-  libpulseaudio,
-  libdrm,
-}:
-mkDerivation rec {
-  pname = "hpmyroom";
-  version = "12.13.0.0749";
-
-  src = fetchurl {
-    url = "https://www.myroom.hpe.com/downloadfiles/${pname}-${version}.x86_64.rpm";
-    sha256 = "sha256-Ff3j14rC2ZHhNJLPxvKn9Sxyv351HuHbggclwOuFfX4=";
-  };
-
-  nativeBuildInputs = [
-    rpmextract
-    autoPatchelfHook
-  ];
-
-  buildInputs = [
-    libuuid
-    libXtst
-    libXScrnSaver
-    libXfixes
-    alsa-lib
-    freetype
-    fontconfig
-    libXext
-    libGL
-    libpng
-    libxcb
-    libpulseaudio
-    libdrm
-    glib # For libgobject
-    stdenv.cc.cc # For libstdc++
-    xorg.libX11
-  ]
-  ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-  ]);
-
-  unpackPhase = ''
-    rpmextract $src
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mv usr $out
-
-    runHook postInstall
-  '';
-
-  qtWrapperArgs = [
-    "--prefix QT_XKB_CONFIG_ROOT : '${xorg.xkeyboardconfig}/share/X11/xkb'"
-  ];
-
-  postFixup = ''
-    substituteInPlace $out/share/applications/HP-myroom.desktop \
-      --replace /usr/bin/hpmyroom hpmyroom \
-      --replace Icon=/usr/share/hpmyroom/Resources/MyRoom.png Icon=$out/share/hpmyroom/Resources/MyRoom.png
-
-    ln -s ${libpng}/lib/libpng.so $out/lib/hpmyroom/libpng15.so.15
-  '';
-
-  meta = {
-    description = "Client for HPE's MyRoom web conferencing solution";
-    maintainers = with lib.maintainers; [ johnazoidberg ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.unfree;
-    homepage = "https://myroom.hpe.com";
-    # TODO: A Darwin binary is available upstream
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "hpmyroom";
-    broken = true; # requires libpng15
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8880d26a6e64..1033d5f1cacb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1196,6 +1196,7 @@ mapAliases {
   hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
   hmetis = throw "'hmetis' has been removed as it was unmaintained and the upstream was unavailable"; # Added 2025-05-05
   hop-cli = throw "hop-cli has been removed as the service has been shut-down"; # Added 2024-08-13
+  hpmyroom = throw "hpmyroom has been removed because it has been marked as broken since May 2024."; # Added 2025-10-11
   hpp-fcl = coal; # Added 2024-11-15
   ht-rust = throw "'ht-rust' has been renamed to/replaced by 'xh'"; # Converted to throw 2024-10-17
   hydra_unstable = hydra; # Added 2024-08-22
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7929573bb49d..670290e77190 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11418,8 +11418,6 @@ with pkgs;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
-  hpmyroom = libsForQt5.callPackage ../applications/networking/hpmyroom { };
-
   hugin = callPackage ../applications/graphics/hugin {
     wxGTK = wxGTK32;
   };
