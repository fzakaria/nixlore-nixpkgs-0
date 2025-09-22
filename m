From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/75] nixos/logrotate: lib.foldr -> lib.any
Date: Mon, 22 Sep 2025 23:31:21 +0000
Message-ID: <445357.patch.b44e1cc96a8b@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/b44e1cc96a8b46feff1508f1d09779500a42c5f8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/logging/logrotate.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
index 92878f055ce8..0276e74848e0 100644
--- a/nixos/modules/services/logging/logrotate.nix
+++ b/nixos/modules/services/logging/logrotate.nix
@@ -120,7 +120,7 @@ let
     '';
   };
 
-  mailOption = lib.optionalString (lib.foldr (n: a: a || (n.mail or false) != false) false (
+  mailOption = lib.optionalString (lib.any (n: n.mail or true) (
     lib.attrValues cfg.settings
   )) "--mail=${pkgs.mailutils}/bin/mail";
 in
@@ -146,7 +146,7 @@ in
   options = {
     services.logrotate = {
       enable = lib.mkEnableOption "the logrotate systemd service" // {
-        default = lib.foldr (n: a: a || n.enable) false (lib.attrValues cfg.settings);
+        default = lib.any (n: n.enable) (lib.attrValues cfg.settings);
         defaultText = lib.literalExpression "cfg.settings != {}";
       };
 
