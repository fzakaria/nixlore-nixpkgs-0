From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] tuntox: 0.0.10 -> 0.0.10.1-unstable-2025-08-27
Date: Sun, 14 Sep 2025 21:48:51 +0000
Message-ID: <443007.patch.bf78d25f0ca8@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/bf78d25f0ca86e8911eaa5b09a693d9494565ccd
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost all of those deps were not being used before either. I don’t
really know.
---
 pkgs/by-name/tu/tuntox/package.nix | 79 ++++++------------------------
 1 file changed, 14 insertions(+), 65 deletions(-)

diff --git a/pkgs/by-name/tu/tuntox/package.nix b/pkgs/by-name/tu/tuntox/package.nix
index dc3c0fbc1a13..816a508ad8cd 100644
--- a/pkgs/by-name/tu/tuntox/package.nix
+++ b/pkgs/by-name/tu/tuntox/package.nix
@@ -1,99 +1,48 @@
 {
   lib,
   stdenv,
-  cscope,
   fetchFromGitHub,
-  fetchpatch,
-  git,
-  libevent,
-  libopus,
-  libsodium,
-  libtoxcore,
-  libvpx,
-  msgpack,
   pkg-config,
+  libtoxcore,
   python3,
-  python3Packages,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tuntox";
-  version = "0.0.10";
+  version = "0.0.10.1-unstable-2025-08-27";
 
   src = fetchFromGitHub {
     owner = "gjedeer";
     repo = "tuntox";
-    rev = version;
-    sha256 = "sha256-c/0OxUH8iw8nRuVg4Fszf6Z/JiEV+m0B2ofzy81uFu8=";
+    rev = "4c9fc50da3f7d7b3d5e3981ede66819644e1af0d";
+    hash = "sha256-mqhCLIJOQfiSWi6iY56ZPQmXSLhdC/yX1KAItEz8sZo=";
   };
 
   nativeBuildInputs = [
-    cscope
-    git
     pkg-config
   ];
 
   buildInputs = [
-    libopus
     libtoxcore
-    libsodium
-    libevent
-    libvpx
-    msgpack
-    python3
   ];
 
-  pythonBuildInputs = with python3Packages; [
-    jinja2
-    requests
-  ];
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  patches = [
-    # https://github.com/gjedeer/tuntox/pull/67
-    (fetchpatch {
-      url = "https://github.com/gjedeer/tuntox/compare/a646402f42e120c7148d4de29dbdf5b09027a80a..365d2e5cbc0e3655fb64c204db0515f5f4cdf5a4.patch";
-      sha256 = "sha256-P3uIRnV+pBi3s3agGYUMt2PZU4CRxx/DUR8QPVQ+UN8=";
-    })
-  ];
+  buildFlags = [ "tuntox_nostatic" ];
 
   postPatch = ''
-    substituteInPlace gitversion.h --replace '7d45afdf7d00a95a8c3687175e2b1669fa1f7745' '365d2e5cbc0e3655fb64c204db0515f5f4cdf5a4'
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    substituteInPlace Makefile --replace ' -static ' ' '
-    substituteInPlace Makefile --replace 'CC=gcc' ' '
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace Makefile.mac --replace '.git/HEAD .git/index' ' '
-    substituteInPlace Makefile.mac --replace '/usr/local/lib/libtoxcore.a' '${libtoxcore}/lib/libtoxcore.a'
-    substituteInPlace Makefile.mac --replace '/usr/local/lib/libsodium.a' '${libsodium}/lib/libsodium.dylib'
-    substituteInPlace Makefile.mac --replace 'CC=gcc' ' '
+    substituteInPlace Makefile \
+      --replace-fail '$(shell git rev-parse HEAD)' "${finalAttrs.src.rev}"
   '';
 
-  buildPhase =
-    ''''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
-      make
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      make -f Makefile.mac tuntox
-    '';
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mv tuntox $out/bin/
-  '';
-
-  doCheck = false;
-
-  meta = with lib; {
+  meta = {
     description = "Tunnel TCP connections over the Tox protocol";
     mainProgram = "tuntox";
     homepage = "https://github.com/gjedeer/tuntox";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
       willcohen
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
