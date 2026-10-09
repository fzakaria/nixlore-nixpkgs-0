From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/64] slepc: use unittestFlags, enable structuredAttrs
Date: Fri, 09 Oct 2026 10:55:45 +0000
Message-ID: <572090.patch.683a2e64813d@nixpkgs.nixlore.dev>
In-Reply-To: <572090@nixpkgs.nixlore.dev>
References: <572090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572090/commits/683a2e64813d100b9cfb9c427070f54b3f657be8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slepc/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sl/slepc/package.nix b/pkgs/by-name/sl/slepc/package.nix
index 5643d8620af6..63078fad14c9 100644
--- a/pkgs/by-name/sl/slepc/package.nix
+++ b/pkgs/by-name/sl/slepc/package.nix
@@ -84,9 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   installCheckTarget = [ "check_install" ];
 
-  unittestFlagsArray = [
-    "-s"
-    "src/binding/slepc4py/test"
+  unittestFlags = [
+    "--start-directory=src/binding/slepc4py/test"
     "-v"
   ];
 
@@ -94,6 +93,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Scalable Library for Eigenvalue Problem Computations";
     homepage = "https://slepc.upv.es";
