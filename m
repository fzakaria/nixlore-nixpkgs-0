From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] cpp-utilities: enable structuredAttrs
Date: Mon, 23 Nov 2026 21:26:10 +0000
Message-ID: <592270.patch.5d9e6f9c17b3@nixpkgs.nixlore.dev>
In-Reply-To: <592270@nixpkgs.nixlore.dev>
References: <592270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592270/commits/5d9e6f9c17b3d2572adf0abdba35f1b149854860
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cp/cpp-utilities/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cp/cpp-utilities/package.nix b/pkgs/by-name/cp/cpp-utilities/package.nix
index 1a232e699a1c..720e076c8b32 100644
--- a/pkgs/by-name/cp/cpp-utilities/package.nix
+++ b/pkgs/by-name/cp/cpp-utilities/package.nix
@@ -31,14 +31,15 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [ "-DBUILD_SHARED_LIBS=ON" ];
 
   # Otherwise, tests fail since the resulting shared object libc++utilities.so is only available in PWD of the make files
-  preCheck = ''
-    checkFlagsArray+=(
-      "LD_LIBRARY_PATH=$PWD"
-    )
-  '';
+  checkFlags = [
+    "LD_LIBRARY_PATH=$(PWD)"
+  ];
+
   # tests fail on Darwin
   doCheck = !stdenv.hostPlatform.isDarwin;
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/Martchus/cpp-utilities";
     description = "Common C++ classes and routines used by @Martchus' applications featuring argument parser, IO and conversion utilities";
