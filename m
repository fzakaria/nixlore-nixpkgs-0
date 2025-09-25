From: "dot-file" <Random145@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ly: allow null in settings option
Date: Thu, 25 Sep 2025 15:30:46 +0000
Message-ID: <446062.patch.c87632526b68@nixpkgs.nixlore.dev>
In-Reply-To: <446062@nixpkgs.nixlore.dev>
References: <446062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446062/commits/c87632526b68d58b6473dbc38eb6f4af54863e59
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some options in ly's config.ini can have null as their value (for example, session_log), but the settings option in the NixOS module accepted only str, int and bool types.
---
 nixos/modules/services/display-managers/ly.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 3dded8ed0624..6878657ebc6a 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -67,11 +67,11 @@ in
       settings = mkOption {
         type =
           with lib.types;
-          attrsOf (oneOf [
+          attrsOf (nullOr (oneOf [
             str
             int
             bool
-          ]);
+          ]));
         default = { };
         example = {
           load = false;
