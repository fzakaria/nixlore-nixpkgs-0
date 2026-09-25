From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] immich-cli: enable __structuredAttrs and strictDeps
Date: Fri, 25 Sep 2026 15:15:14 +0000
Message-ID: <566887.patch.917c91fbf5f2@nixpkgs.nixlore.dev>
In-Reply-To: <566887@nixpkgs.nixlore.dev>
References: <566887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566887/commits/917c91fbf5f298669bbced83d0368d3eb1a210cd
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/immich-cli/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/im/immich-cli/package.nix b/pkgs/by-name/im/immich-cli/package.nix
index a719db4480ea..3213aa412cf0 100644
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
   nativeBuildInputs = [
     jq
     makeWrapper
@@ -20,6 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
     immich.pnpm
   ];
 
+  buildInputs = [
+    runtimeShellPackage
+  ];
+
   buildPhase = ''
     runHook preBuild
 
