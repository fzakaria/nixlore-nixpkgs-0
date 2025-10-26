From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] nixos/logrotate: lib.foldr -> lib.any
Date: Sun, 26 Oct 2025 11:13:00 +0000
Message-ID: <455792.patch.585aded0ba07@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/585aded0ba07b2082270bcd2c0ed8f8153d8d021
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
 
