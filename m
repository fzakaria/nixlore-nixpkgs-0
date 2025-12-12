From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] karakeep: insert full path to (gnu)tar in CLI command
Date: Fri, 12 Dec 2025 13:43:39 +0000
Message-ID: <470153.patch.23aa3c2a7ac1@nixpkgs.nixlore.dev>
In-Reply-To: <470153@nixpkgs.nixlore.dev>
References: <470153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470153/commits/23aa3c2a7ac12b2152fa4a8bfc4918c972c6b077
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aac27313ae73cdcd5bc84069449a96231dc0062d)
---
 pkgs/by-name/ka/karakeep/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index e872fcc4e436..4c30b7cfe3f3 100644
--- a/pkgs/by-name/ka/karakeep/package.nix
+++ b/pkgs/by-name/ka/karakeep/package.nix
@@ -6,6 +6,7 @@
   testers,
   nodejs,
   node-gyp,
+  gnutar,
   inter,
   python3,
   srcOnly,
@@ -30,8 +31,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./patches/use-local-font.patch
     ./patches/dont-lock-pnpm-version.patch
   ];
+
   postPatch = ''
     ln -s ${inter}/share/fonts/truetype ./apps/web/app/fonts
+
+    substituteInPlace apps/cli/src/commands/dump.ts \
+      --replace-fail 'spawn("tar"' 'spawn("${lib.getExe gnutar}"'
   '';
 
   nativeBuildInputs = [
@@ -40,6 +45,11 @@ stdenv.mkDerivation (finalAttrs: {
     node-gyp
     pnpm.configHook
   ];
+
+  buildInputs = [
+    gnutar
+  ];
+
   pnpmDeps = pnpm.fetchDeps {
     inherit (finalAttrs) pname version;
 
