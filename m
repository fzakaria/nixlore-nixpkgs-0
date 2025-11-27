From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] utf8proc: allow static build
Date: Thu, 27 Nov 2025 16:27:36 +0000
Message-ID: <465667.patch.641ce168dae2@nixpkgs.nixlore.dev>
In-Reply-To: <465667@nixpkgs.nixlore.dev>
References: <465667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465667/commits/641ce168dae237feacf87ed5b83fcf7495dbfa1f
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build continues to default to a shared lib.
Also switch to lib.cmakeBool instead of raw strings for easier handling of boolean logic.
---
 pkgs/by-name/ut/utf8proc/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ut/utf8proc/package.nix b/pkgs/by-name/ut/utf8proc/package.nix
index 887bab5ee0be..a817385cc3d7 100644
--- a/pkgs/by-name/ut/utf8proc/package.nix
+++ b/pkgs/by-name/ut/utf8proc/package.nix
@@ -7,6 +7,8 @@
   tmux,
   fcft,
   arrow-cpp,
+  # build config
+  enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,8 +25,8 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ cmake ];
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    "-DUTF8PROC_ENABLE_TESTING=ON"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!enableStatic))
+    (lib.cmakeBool "UTF8PROC_ENABLE_TESTING" doCheck)
   ];
 
   doCheck = true;
