From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] groonga: modernize
Date: Thu, 24 Sep 2026 08:03:28 +0000
Message-ID: <566413.patch.01ab9375cdf7@nixpkgs.nixlore.dev>
In-Reply-To: <566413@nixpkgs.nixlore.dev>
References: <566413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566413/commits/01ab9375cdf77415ae4c7d92c76747f030a77fa9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/gr/groonga/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/groonga/package.nix b/pkgs/by-name/gr/groonga/package.nix
index 51dd2acc0476..f7e1aaf8d8e0 100644
--- a/pkgs/by-name/gr/groonga/package.nix
+++ b/pkgs/by-name/gr/groonga/package.nix
@@ -12,6 +12,7 @@
   testers,
   xxhash,
   zstd,
+  versionCheckHook,
   postgresqlPackages,
   suggestSupport ? false,
   zeromq,
@@ -38,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    mecab # mecab-config
     pkg-config
   ];
 
@@ -63,11 +65,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = lib.optionalString zlibSupport "-I${zlib.dev}/include";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   passthru.tests = {
     inherit (postgresqlPackages) pgroonga;
-    version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-    };
     pkg-config = testers.hasPkgConfigModules {
       package = finalAttrs.finalPackage;
       moduleNames = [ "groonga" ];
@@ -76,10 +81,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://groonga.org/";
+    changelog = "https://groonga.org/docs/news/${lib.versions.major finalAttrs.version}.html#release-${
+      lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version
+    }";
     description = "Open-source fulltext search engine and column store";
     license = lib.licenses.lgpl21;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    mainProgram = "groonga";
     longDescription = ''
       Groonga is an open-source fulltext search engine and column store.
       It lets you write high-performance applications that requires fulltext search.
