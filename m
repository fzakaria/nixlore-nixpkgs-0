From: "Anton Tetov" <anton@tetov.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] karakeep: insert full path to (gnu)tar in CLI command
Date: Sun, 04 Jan 2026 21:36:55 +0000
Message-ID: <476961.patch.7e00e3b051f2@nixpkgs.nixlore.dev>
In-Reply-To: <476961@nixpkgs.nixlore.dev>
References: <476961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476961/commits/7e00e3b051f280c0ebe19dfbc47f628d1212e36b
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aac27313ae73cdcd5bc84069449a96231dc0062d)
---
 pkgs/by-name/ka/karakeep/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ka/karakeep/package.nix b/pkgs/by-name/ka/karakeep/package.nix
index 3f1af1eae8fa..abc207a891b1 100644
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
@@ -29,8 +30,12 @@ stdenv.mkDerivation (finalAttrs: {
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
     pnpmConfigHook
     pnpm_9
   ];
+
+  buildInputs = [
+    gnutar
+  ];
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version;
     pnpm = pnpm_9;
