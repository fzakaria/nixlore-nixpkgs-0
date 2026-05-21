From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fetch-yarn-deps: remove unused `nodejs` argument
Date: Thu, 21 May 2026 10:10:08 +0000
Message-ID: <522606.patch.617b299a4047@nixpkgs.nixlore.dev>
In-Reply-To: <522606@nixpkgs.nixlore.dev>
References: <522606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522606/commits/617b299a404798ae97693a08cb4e6aad32ce6410
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/default.nix   | 1 -
 pkgs/by-name/ma/matrix-appservice-discord/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index fefb40db0176..19b7eeaee7a5 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -9,7 +9,6 @@
   nix-prefetch-git,
   fetchurl,
   jq,
-  nodejs,
   nodejs-slim,
   prefetch-yarn-deps,
   fixup-yarn-lock,
diff --git a/pkgs/by-name/ma/matrix-appservice-discord/package.nix b/pkgs/by-name/ma/matrix-appservice-discord/package.nix
index a397c6226bde..7330ecea5b45 100644
--- a/pkgs/by-name/ma/matrix-appservice-discord/package.nix
+++ b/pkgs/by-name/ma/matrix-appservice-discord/package.nix
@@ -25,11 +25,11 @@ let
     nodejs = nodejs_20;
   };
   yarnConfigHook' = yarnConfigHook.override {
-    nodejs = nodejs_20;
+    nodejs-slim = nodejs_20;
     yarn = yarn';
   };
   yarnBuildHook' = yarnBuildHook.override {
-    nodejs = nodejs_20;
+    nodejs-slim = nodejs_20;
     yarn = yarn';
   };
   matrix-sdk-crypto-nodejs' = matrix-sdk-crypto-nodejs.override {
