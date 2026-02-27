From: "Vincent Dlugosch" <dlugoschvincent@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obs-studio-plugins.obs-backgroundremoval: 1.1.13 -> 1.3.7
Date: Fri, 27 Feb 2026 14:53:09 +0000
Message-ID: <494835.patch.585391348eb2@nixpkgs.nixlore.dev>
In-Reply-To: <494835@nixpkgs.nixlore.dev>
References: <494835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494835/commits/585391348eb29fd21575637a53c62da3a0c25038
X-GitHub-Login: dlugoschvincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/royshil/obs-backgroundremoval/releases/tag/1.3.7

https://github.com/royshil/obs-backgroundremoval/compare/1.3.6...1.3.7

Adapt to upstream CMake preset changes in 1.3.7:

- switch preset to ubuntu-x86_64

- clear VCPKG_TARGET_TRIPLET and enable USE_PKGCONFIG so nixpkgs uses system deps

- add pkg-config to nativeBuildInputs

Also switch fetchFromGitHub owner from redirected occ-ai to canonical royshil.

chore: sepereate arguments and remove suppposedly ignored cmake flags

chore: change to ci build target
---
 .../plugins/obs-backgroundremoval/default.nix     | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
index 0d8e37e71f70..916771d62ae7 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
@@ -8,23 +8,25 @@
   onnxruntime,
   opencv,
   qt6,
+  pkg-config,
   curl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "obs-backgroundremoval";
-  version = "1.1.13";
+  version = "1.3.7";
 
   src = fetchFromGitHub {
-    owner = "occ-ai";
+    owner = "royshil";
     repo = "obs-backgroundremoval";
     rev = version;
-    hash = "sha256-QoC9/HkwOXMoFNvcOxQkGCLLAJmsja801LKCNT9O9T0=";
+    hash = "sha256-bl0KixfBnBeyidZ4+RJhX4TDy33l9awo0wISMr7XUwk=";
   };
 
   nativeBuildInputs = [
     cmake
     ninja
+    pkg-config
   ];
   buildInputs = [
     obs-studio
@@ -37,11 +39,12 @@ stdenv.mkDerivation rec {
   dontWrapQtApps = true;
 
   cmakeFlags = [
-    "--preset linux-x86_64"
+    "--preset"
+    "ubuntu-ci-x86_64"
     "-DCMAKE_MODULE_PATH:PATH=${src}/cmake"
+    "-DVCPKG_TARGET_TRIPLET="
+    "-DUSE_PKGCONFIG=ON"
     "-DUSE_SYSTEM_ONNXRUNTIME=ON"
-    "-DUSE_SYSTEM_OPENCV=ON"
-    "-DDISABLE_ONNXRUNTIME_GPU=ON"
   ];
 
   buildPhase = ''
