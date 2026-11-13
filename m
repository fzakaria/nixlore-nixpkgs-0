From: "Samuel Huang" <hi@sgh.ng>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.2.6 -> 2.3.0
Date: Fri, 13 Nov 2026 18:02:39 +0000
Message-ID: <587786.patch.0208cdfd0f72@nixpkgs.nixlore.dev>
In-Reply-To: <587786@nixpkgs.nixlore.dev>
References: <587786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587786/commits/0208cdfd0f720363430321fa48112ccecfeee240
X-GitHub-Login: sghng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anomalyco/opencode/compare/v2.2.6...v2.3.0
Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.3.0

Assisted-by: Hermes Agent (Kimi k3.1-pro)
---
 pkgs/by-name/op/opencode/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 59e30d748996..9e65497b68aa 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -79,9 +79,9 @@ let
 
       outputHash =
         if stdenv.hostPlatform.isLinux then
-          "sha256-UOF9owEBSuVKX/hBhef7Wr4ymlNgTL21BiVBr+9a8Zo="
+          "sha256-zaRjXditlZ8C741SeBv8n0ChlfYFrD/l0fKcuo2dxrI="
         else if stdenv.hostPlatform.isDarwin then
-          "sha256-6VvzodSiEko+Q9UldOJ0V4eV2Gd6JelpYNUMBnI5W/c="
+          "sha256-LVqM4EJpSYmAFOJpyXwj0YySJx/ip2aXR8SrufVOHtE="
         else
           throw "Unsupported platform";
       outputHashMode = "recursive";
@@ -89,7 +89,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.2.6";
+  version = "2.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6Of4/r4SKYtxMbHISu8/4yzSpCfHNGuTwfKdAKjNJnM=";
+    hash = "sha256-7vw0TcaFsMN+XbZoU1gwHE1r8ppPPK0CTQqPbVQozT8=";
   };
 
   postPatch =
@@ -182,7 +182,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     install -Dm644 cli.json $out/share/cli.json
     install -Dm644 config.json $out/share/config.json
-    install -Dm644 ../web/public/theme.json $out/share/theme.json
+    install -Dm644 ../../services/site/public/v1/docs/theme.json $out/share/theme.json
 
     runHook postInstall
   '';
