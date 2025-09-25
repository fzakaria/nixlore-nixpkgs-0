From: "dot-file" <Random145@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/ly: add types.nullOr in settings
Date: Thu, 25 Sep 2025 18:39:18 +0000
Message-ID: <446119.patch.2f755c315314@nixpkgs.nixlore.dev>
In-Reply-To: <446119@nixpkgs.nixlore.dev>
References: <446119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446119/commits/2f755c315314e43e1ba705ba298c584c1577a594
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some options in ly's config.ini can have null as their value (for example, session_log), but the settings option in the NixOS module accepted only str, int and bool types.
---
 nixos/modules/services/display-managers/ly.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 3dded8ed0624..1141e4f5dfac 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -67,11 +67,13 @@ in
       settings = mkOption {
         type =
           with lib.types;
-          attrsOf (oneOf [
-            str
-            int
-            bool
-          ]);
+          attrsOf (
+            nullOr (oneOf [
+              str
+              int
+              bool
+            ])
+          );
         default = { };
         example = {
           load = false;
