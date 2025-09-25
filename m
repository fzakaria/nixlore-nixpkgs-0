From: "dot-file" <Random145@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/ly: use iniFmt.lib.types.atom in settings
Date: Thu, 25 Sep 2025 18:39:19 +0000
Message-ID: <446119.patch.60ba321180b0@nixpkgs.nixlore.dev>
In-Reply-To: <446119@nixpkgs.nixlore.dev>
References: <446119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446119/commits/60ba321180b07a92b9fc65cdd5ccf00ab18976ce
X-GitHub-Login: dot-file
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: h7x4 <h7x4@nani.wtf>
---
 nixos/modules/services/display-managers/ly.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
index 1141e4f5dfac..07e3dd25dd5b 100644
--- a/nixos/modules/services/display-managers/ly.nix
+++ b/nixos/modules/services/display-managers/ly.nix
@@ -67,13 +67,7 @@ in
       settings = mkOption {
         type =
           with lib.types;
-          attrsOf (
-            nullOr (oneOf [
-              str
-              int
-              bool
-            ])
-          );
+          attrsOf iniFmt.lib.types.atom;
         default = { };
         example = {
           load = false;
