From: "Elec3137" <elec3137@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/foot: use cfg.package instead of hardcoding pkgs.foot
Date: Tue, 24 Feb 2026 16:50:19 +0000
Message-ID: <493708.patch.712437666997@nixpkgs.nixlore.dev>
In-Reply-To: <493708@nixpkgs.nixlore.dev>
References: <493708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493708/commits/712437666997abefd6bf93aaf43c8250083e3455
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/foot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/foot/default.nix b/nixos/modules/programs/foot/default.nix
index bf61863ab093..e80195cf9622 100644
--- a/nixos/modules/programs/foot/default.nix
+++ b/nixos/modules/programs/foot/default.nix
@@ -85,7 +85,7 @@ in
 
     programs = {
       foot.settings.main.include = lib.optionals (cfg.theme != null) [
-        "${pkgs.foot.themes}/share/foot/themes/${cfg.theme}"
+        "${cfg.package.themes}/share/foot/themes/${cfg.theme}"
       ];
       # https://codeberg.org/dnkl/foot/wiki#user-content-shell-integration
       bash.interactiveShellInit = lib.mkIf cfg.enableBashIntegration ". ${./bashrc} # enable shell integration for foot terminal";
