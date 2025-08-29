From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nqp: clean up
Date: Fri, 29 Aug 2025 04:28:03 +0000
Message-ID: <438120.patch.d696adc7c463@nixpkgs.nixlore.dev>
In-Reply-To: <438120@nixpkgs.nixlore.dev>
References: <438120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438120/commits/d696adc7c463e61624001c0b1bbd8da44c35a75c
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/nqp.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/rakudo/nqp.nix b/pkgs/development/interpreters/rakudo/nqp.nix
index 75b07b83b78a..ef145c37003c 100644
--- a/pkgs/development/interpreters/rakudo/nqp.nix
+++ b/pkgs/development/interpreters/rakudo/nqp.nix
@@ -6,22 +6,20 @@
   moarvm,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "nqp";
   version = "2025.06.1";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
-    owner = "raku";
+    owner = "Raku";
     repo = "nqp";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-zM3JilRBbx2r8s+dj9Yn8m2SQfQFnn1bxOUiz3Q7FT8=";
     fetchSubmodules = true;
   };
 
-  buildInputs = [ perl ];
-
-  configureScript = "${perl}/bin/perl ./Configure.pl";
+  configureScript = "${lib.getExe perl} ./Configure.pl";
 
   # Fix for issue where nqp expects to find files from moarvm in the same output:
   # https://github.com/Raku/nqp/commit/e6e069507de135cc71f77524455fc6b03b765b2f
@@ -34,10 +32,11 @@ stdenv.mkDerivation rec {
 
   configureFlags = [
     "--backends=moar"
-    "--with-moar=${moarvm}/bin/moar"
+    "--with-moar=${lib.getExe moarvm}"
   ];
 
   doCheck = true;
+  nativeCheckInputs = [ perl ];
 
   meta = {
     description = "Lightweight Raku-like environment for virtual machines";
@@ -49,5 +48,6 @@ stdenv.mkDerivation rec {
       sgo
       prince213
     ];
+    mainProgram = "nqp";
   };
-}
+})
