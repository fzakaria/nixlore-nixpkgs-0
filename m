From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] immich-cli: enable __structuredAttrs and strictDeps
Date: Fri, 25 Sep 2026 12:23:23 +0000
Message-ID: <566831.patch.df53c2d2f359@nixpkgs.nixlore.dev>
In-Reply-To: <566831@nixpkgs.nixlore.dev>
References: <566831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566831/commits/df53c2d2f35965da8ced18dfa981072669d06426
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 917c91fbf5f298669bbced83d0368d3eb1a210cd)
---
 pkgs/by-name/im/immich-cli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index 3c16240a6ba3..14ba58068931 100644
--- a/pkgs/by-name/im/immich-cli/package.nix
+++ b/pkgs/by-name/im/immich-cli/package.nix
@@ -4,6 +4,7 @@
   jq,
   nodejs,
   makeWrapper,
+  runtimeShellPackage,
   stdenv,
   versionCheckHook,
   pnpmConfigHook,
@@ -12,6 +13,9 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "immich-cli";
   inherit (immich) version src pnpmDeps;
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   postPatch = ''
     local -r cli_version="$(jq -r .version cli/package.json)"
     test "$cli_version" = ${finalAttrs.version} \
@@ -26,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     immich.pnpm
   ];
 
+  buildInputs = [
+    runtimeShellPackage
+  ];
+
   buildPhase = ''
     runHook preBuild
 
