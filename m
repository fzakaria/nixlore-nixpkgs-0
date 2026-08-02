From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: make array-bounds non-fatal for gcc 16
Date: Sun, 02 Aug 2026 00:45:17 +0000
Message-ID: <548281.patch.d4d2506e84bf@nixpkgs.nixlore.dev>
In-Reply-To: <548281@nixpkgs.nixlore.dev>
References: <548281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548281/commits/d4d2506e84bf1db56c89231b88fb4a6e83f3b98b
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GCC 16 triggers `array-bounds` warnings on optimized builds with
reference to some code within the STL. Since it does not occur in
unoptimized builds, refers to a mutex that does not appear to exist
outside the STL, and the message matches a known GCC 16 bug, this
appears to be a false positive and we downgrade this error to a warning
to fix the build.

Related GCC issue: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
Example failing build logs: https://hydra.nixos.org/build/339164126/log
---
 pkgs/development/compilers/binaryen/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 8868590af83f..c5e99c03388d 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -36,6 +36,15 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  # GCC 16 triggers `array-bounds` warnings on optimized builds with reference
+  # to some code within the STL. Since it does not occur in unoptimized builds,
+  # refers to a mutex that does not appear to exist outside the STL, and the
+  # message matches a known GCC 16 bug, this appears to be a false positive and
+  # we downgrade this error to a warning in order to fix the build.
+  # Related GCC issue: https://gcc.gnu.org/bugzilla/show_bug.cgi?id=122197
+  # Binaryen issue: https://github.com/WebAssembly/binaryen/issues/8950
+  cmakeFlags = [ (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-Wno-error=array-bounds") ];
+
   preConfigure = ''
     if [ -n "$doCheck" ]; then
       sed -i '/gtest/d' third_party/CMakeLists.txt
