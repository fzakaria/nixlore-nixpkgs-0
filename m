From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] opl3bankeditor: remove common file
Date: Fri, 27 Feb 2026 16:52:52 +0000
Message-ID: <494872.patch.ce5dcbf15cc1@nixpkgs.nixlore.dev>
In-Reply-To: <494872@nixpkgs.nixlore.dev>
References: <494872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494872/commits/ce5dcbf15cc119eb2b6e123370b5076cbc8f910a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/opl3bankeditor/common.nix | 80 ----------------------
 1 file changed, 80 deletions(-)
 delete mode 100644 pkgs/tools/audio/opl3bankeditor/common.nix

diff --git a/pkgs/tools/audio/opl3bankeditor/common.nix b/pkgs/tools/audio/opl3bankeditor/common.nix
deleted file mode 100644
index c6f8ea4351ff..000000000000
--- a/pkgs/tools/audio/opl3bankeditor/common.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  pname,
-  chip,
-  version,
-  sha256,
-  extraPatches ? [ ],
-}:
-
-{
-  mkDerivation,
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  dos2unix,
-  cmake,
-  pkg-config,
-  qttools,
-  qtbase,
-  qwt6_1,
-  rtaudio,
-  rtmidi,
-}:
-
-let
-  binname = "${chip} Bank Editor";
-  mainProgram = "${lib.strings.toLower chip}_bank_editor";
-in
-mkDerivation rec {
-  inherit pname version;
-
-  src = fetchFromGitHub {
-    owner = "Wohlstand";
-    repo = pname;
-    rev = "v${version}";
-    inherit sha256;
-  };
-
-  prePatch = ''
-    dos2unix CMakeLists.txt
-  '';
-
-  patches = extraPatches;
-
-  nativeBuildInputs = [
-    dos2unix
-    cmake
-    pkg-config
-    qttools
-  ];
-
-  buildInputs = [
-    qtbase
-    qwt6_1
-    rtaudio
-    rtmidi
-  ];
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir $out/{bin,Applications}
-    mv "${binname}.app" $out/Applications/
-
-    install_name_tool -change {,${qwt6_1}/lib/}libqwt.6.dylib "$out/Applications/${binname}.app/Contents/MacOS/${binname}"
-
-    ln -s "$out/Applications/${binname}.app/Contents/MacOS/${binname}" $out/bin/${mainProgram}
-  '';
-
-  meta = {
-    inherit mainProgram;
-    description = "Small cross-platform editor of the ${chip} FM banks of different formats";
-    homepage = src.meta.homepage;
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ OPNA2608 ];
-  };
-}
