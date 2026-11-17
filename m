From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/pelican-panel: use phpPackages, add yarn-berry
Date: Tue, 17 Nov 2026 18:30:20 +0000
Message-ID: <589604.patch.b6aefe4b89ee@nixpkgs.nixlore.dev>
In-Reply-To: <589604@nixpkgs.nixlore.dev>
References: <589604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589604/commits/b6aefe4b89eef778c072ae5d6dadd598a0ae80e4
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/pelican-panel.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/pelican-panel.nix b/nixos/modules/services/misc/pelican-panel.nix
index 41753b43648f..e730e6821350 100644
--- a/nixos/modules/services/misc/pelican-panel.nix
+++ b/nixos/modules/services/misc/pelican-panel.nix
@@ -400,8 +400,9 @@ in
             wantedBy = [ "multi-user.target" ];
 
             path = with pkgs; [
-              php
-              php.packages.composer
+              cfg.phpPackage
+              cfg.phpPackage.packages.composer
+              yarn-berry
               git
               unzip
             ];
