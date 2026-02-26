From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] documenso: pin nodejs to fix build
Date: Thu, 26 Feb 2026 19:01:52 +0000
Message-ID: <494454.patch.3ab3bd373225@nixpkgs.nixlore.dev>
In-Reply-To: <494454@nixpkgs.nixlore.dev>
References: <494454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494454/commits/3ab3bd373225d95f32c7b214b0c7bd4af9fb6860
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/documenso/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/documenso/package.nix b/pkgs/by-name/do/documenso/package.nix
index c6978b7ddfaf..418d325eddb8 100644
--- a/pkgs/by-name/do/documenso/package.nix
+++ b/pkgs/by-name/do/documenso/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  nodejs,
+  nodejs_22,
   node-gyp,
   node-pre-gyp,
   pixman,
@@ -18,6 +18,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "documenso";
+  nodejs = nodejs_22;
   version = "1.12.6";
 
   src = fetchFromGitHub {
@@ -84,7 +85,7 @@ buildNpmPackage (finalAttrs: {
     export PRISMA_SCHEMA_ENGINE_BINARY=${prisma-engines_6}
     cd $out/apps/remix
     ${lib.getExe prisma_6} migrate deploy --schema ../../packages/prisma/schema.prisma
-    ${lib.getExe nodejs} build/server/main.js
+    ${lib.getExe nodejs_22} build/server/main.js
     EOF
           chmod +x $out/bin/documenso
 
