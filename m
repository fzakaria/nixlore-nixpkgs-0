From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/smartd: improve default for X11 display option
Date: Fri, 07 Aug 2026 23:36:41 +0000
Message-ID: <550343.patch.efcf2b84f292@nixpkgs.nixlore.dev>
In-Reply-To: <550343@nixpkgs.nixlore.dev>
References: <550343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550343/commits/efcf2b84f292752e9ddd9c5d67883f391f560899
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/smartd.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 388c0128dc44..e95b3c21e5f7 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -113,9 +113,12 @@ in
         };
 
         display = lib.mkOption {
-          default = ":${toString config.services.xserver.display}";
-          defaultText = lib.literalExpression ''":''${toString config.services.xserver.display}"'';
-          type = lib.types.str;
+          default = ":${
+            toString (if config.services.xserver.display == null then 0 else config.services.xserver.display)
+          }";
+          defaultText = lib.literalExpression ''
+            ":''${toString (if config.services.xserver.displ(if config.services.xserver.display == null then 0 else config.services.xserver.display)}"
+          '';
           description = "DISPLAY to send X11 notifications to.";
         };
       };
