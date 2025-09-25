From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] espeak-ng: fix cross compiling issue
Date: Thu, 25 Sep 2025 06:40:30 +0000
Message-ID: <445958.patch.517223133936@nixpkgs.nixlore.dev>
In-Reply-To: <445958@nixpkgs.nixlore.dev>
References: <445958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445958/commits/517223133936e3715d61f8d6b8ebd918077fd981
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #445853

Fix the cross compilation issues that came from intonations being built
by the native version of espeak-ng

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 pkgs/applications/audio/espeak-ng/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
index 77e7df1e8549..71aa235bd663 100644
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ b/pkgs/applications/audio/espeak-ng/default.nix
@@ -28,6 +28,7 @@
   sonicSupport ? true,
   speechPlayerSupport ? true,
   ucdSupport ? false,
+  buildPackages,
 }:
 
 let
@@ -90,6 +91,10 @@ stdenv.mkDerivation rec {
     ronn
     makeWrapper
     which
+  ]
+  # Provide a native espeak-ng when cross compiling so intonations can be built
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    buildPackages.espeak-ng
   ];
 
   buildInputs =
@@ -105,6 +110,10 @@ stdenv.mkDerivation rec {
     (lib.cmakeBool "USE_LIBSONIC" sonicSupport)
     (lib.cmakeBool "USE_MBROLA" mbrolaSupport)
     (lib.cmakeBool "USE_SPEECHPLAYER" speechPlayerSupport)
+  ]
+  # Point CMake to the native build’s binary dir when cross compiling
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DNativeBuild_DIR=${buildPackages.espeak-ng}/bin/"
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
