From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openbao.ui: Fix build by downgrading Node
Date: Thu, 08 Jan 2026 08:49:04 +0000
Message-ID: <478004.patch.4457aea487a5@nixpkgs.nixlore.dev>
In-Reply-To: <478004@nixpkgs.nixlore.dev>
References: <478004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478004/commits/4457aea487a5dc6b8ac605b0703e0af1e161d9d3
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/openbao/openbao/issues/731

Closes https://github.com/NixOS/nixpkgs/issues/477957
---
 pkgs/by-name/op/openbao/ui.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openbao/ui.nix b/pkgs/by-name/op/openbao/ui.nix
index 31e229ae1eba..b3f45503edef 100644
--- a/pkgs/by-name/op/openbao/ui.nix
+++ b/pkgs/by-name/op/openbao/ui.nix
@@ -2,23 +2,27 @@
   stdenvNoCC,
   openbao,
   yarn-berry_3,
-  nodejs,
+  nodejs_22,
 }:
+let
 
+  yarn = yarn-berry_3.override { nodejs = nodejs_22; };
+
+in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = openbao.pname + "-ui";
   inherit (openbao) version src;
   sourceRoot = "${finalAttrs.src.name}/ui";
 
-  offlineCache = yarn-berry_3.fetchYarnBerryDeps {
+  offlineCache = yarn.fetchYarnBerryDeps {
     inherit (finalAttrs) src sourceRoot;
     hash = "sha256-ZG/br4r2YzPPgsysx7MBy1WtUBkar1U84nkKecZ5bvU=";
   };
 
   nativeBuildInputs = [
-    yarn-berry_3.yarnBerryConfigHook
-    nodejs
-    yarn-berry_3
+    yarn.yarnBerryConfigHook
+    nodejs_22
+    yarn
   ];
 
   env.YARN_ENABLE_SCRIPTS = 0;
