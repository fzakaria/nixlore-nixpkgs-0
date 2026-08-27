From: "poz" <poz@poz.pet>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/foot: use mkIf in place of optionals for theme include
Date: Thu, 27 Aug 2026 01:10:08 +0000
Message-ID: <556881.patch.d32d1f338804@nixpkgs.nixlore.dev>
In-Reply-To: <556881@nixpkgs.nixlore.dev>
References: <556881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556881/commits/d32d1f338804e1f9287893609622b2f7300f95d2
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index 85ddc39dec0f..44cd3399cb18 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -89,9 +89,9 @@ in
     ];
 
     programs = {
-      foot.settings.main.include = lib.optionals (cfg.theme != null) [
-        "${cfg.package.themes}/share/foot/themes/${cfg.theme}"
-      ];
+      foot.settings.main = lib.mkIf (cfg.theme != null) {
+        include = [ "${cfg.package.themes}/share/foot/themes/${cfg.theme}" ];
+      };
       # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
       bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ". ${./bashrc} # enable shell integration for foot terminal";
       fish.interactiveShellInit = lib.mkIf cfg.enableFishIntegration "source ${./config.fish} # enable shell integration for foot terminal";
