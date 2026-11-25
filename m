From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codex-security: 0.1.31 -> 0.11.0
Date: Wed, 25 Nov 2026 18:22:09 +0000
Message-ID: <593210.patch.45062efe5120@nixpkgs.nixlore.dev>
In-Reply-To: <593210@nixpkgs.nixlore.dev>
References: <593210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593210/commits/45062efe51209af222035d29dcd682f503f89d9c
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make the plugins directory writable for the build script, and install the schemas directory that the runtime imports.

Diff: https://github.com/openai/codex-security/compare/npm-v0.1.31...npm-v0.11.0

Changelog: https://github.com/openai/codex-security/releases/tag/npm-v0.11.0
---
 pkgs/by-name/co/codex-security/package.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/co/codex-security/package.nix b/pkgs/by-name/co/codex-security/package.nix
index 06f85f59a1d4..826df90064bb 100644
--- a/pkgs/by-name/co/codex-security/package.nix
+++ b/pkgs/by-name/co/codex-security/package.nix
@@ -29,7 +29,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "codex-security";
-  version = "0.1.31";
+  version = "0.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -38,12 +38,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "openai";
     repo = "codex-security";
     tag = "npm-v${finalAttrs.version}";
-    hash = "sha256-TA0dxV9VYvvmPU2ZqI5i0XGHaIzNYhqlkLPztZMbtCQ=";
+    hash = "sha256-n7nMZpep7XyMw3ZycDWR2P60efJUe5Nffvl5lXR2Yxo=";
   };
 
   npmPackage = fetchurl {
     url = "https://registry.npmjs.org/@openai/codex-security/-/codex-security-${finalAttrs.version}.tgz";
-    hash = "sha512-XdxIQ+JQH3iysFPW2VdFcKAJJo+M+G4hR9x/KlVimMcbmocDVtQT+trjjfNPqZUdb2ZHrW7HHGepeRhMbMvCHQ==";
+    hash = "sha512-XxnhiX7fREcw3cbsTOoVVXnctSTeB5eF4ql6TPYVheoIxSPxjkkVO+JQNjeGS3AWWC6h+Lwq0RSRJW0tF9yCKA==";
   };
 
   sourceRoot = "${finalAttrs.src.name}/sdk/typescript";
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_11;
     fetcherVersion = 4;
-    hash = "sha256-7gu3a76l+5XgIbpjr2NFt5Wcp/+LRjUNAaxZ0cW8T8c=";
+    hash = "sha256-lHsFNQjdoR7q97vXjXC02cKRdjRVspkkfSdjzrw2Yxk=";
   };
 
   nativeBuildInputs = [
@@ -76,6 +76,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase = ''
     runHook preBuild
 
+    # The build script generates files under plugins/, outside the source root.
+    chmod --recursive u+w ../../plugins
+
     pnpm run build
 
     runHook postBuild
@@ -89,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm install --force --offline --prod --ignore-scripts --frozen-lockfile
 
     mkdir -p "$out/lib/codex-security"
-    cp -r bin dist node_modules package.json LICENSE README.md \
+    cp -r bin dist schemas node_modules package.json LICENSE README.md \
       "$out/lib/codex-security/"
 
     # The plugin bundle is generated during npm prepack and is not in the source tag.
