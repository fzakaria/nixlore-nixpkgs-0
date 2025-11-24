From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] get-graphql-schema: add updateScript
Date: Mon, 24 Nov 2025 23:39:18 +0000
Message-ID: <464747.patch.4c0dd818cbb2@nixpkgs.nixlore.dev>
In-Reply-To: <464747@nixpkgs.nixlore.dev>
References: <464747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464747/commits/4c0dd818cbb279b69f52993524faadf291852cb1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/get-graphql-schema/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ge/get-graphql-schema/package.nix b/pkgs/by-name/ge/get-graphql-schema/package.nix
index 99eb68f11360..aa863642f494 100644
--- a/pkgs/by-name/ge/get-graphql-schema/package.nix
+++ b/pkgs/by-name/ge/get-graphql-schema/package.nix
@@ -7,6 +7,7 @@
   yarnConfigHook,
   yarnBuildHook,
   npmHooks,
+  nix-update-script,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "get-graphql-schema";
@@ -31,6 +32,8 @@ stdenv.mkDerivation (finalAttrs: {
     nodejs
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fetch and print the GraphQL schema from a GraphQL HTTP endpoint";
     homepage = "https://github.com/prisma-labs/get-graphql-schema";
