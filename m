From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nspr: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 05:48:33 +0000
Message-ID: <595395.patch.d9ad311d5f6d@nixpkgs.nixlore.dev>
In-Reply-To: <595395@nixpkgs.nixlore.dev>
References: <595395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595395/commits/d9ad311d5f6daa81520ba1c0890f4897dbb4e7ab
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ns/nspr/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ns/nspr/package.nix b/pkgs/by-name/ns/nspr/package.nix
index 9784147f643b..5e673df3b7d1 100644
--- a/pkgs/by-name/ns/nspr/package.nix
+++ b/pkgs/by-name/ns/nspr/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   buildPackages,
   nixosTests,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
     cd nspr
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure --replace '@executable_path/' "$out/lib/"
-    substituteInPlace configure.in --replace '@executable_path/' "$out/lib/"
+    substituteInPlace configure --replace-fail '@executable_path/' "$out/lib/"
+    substituteInPlace configure.in --replace-fail '@executable_path/' "$out/lib/"
   '';
 
   env.HOST_CC = "cc";
@@ -48,8 +49,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   passthru.tests = {
     inherit (nixosTests) firefox firefox-esr;
+    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   meta = {
@@ -62,5 +67,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.all;
     license = lib.licenses.mpl20;
+    pkgConfigModules = [ "nspr" ];
   };
 })
