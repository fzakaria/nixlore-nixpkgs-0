From: "Axel Karjalainen" <axel@axka.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/stalwart: document changing defaults to fix doc build
Date: Tue, 10 Feb 2026 17:05:26 +0000
Message-ID: <489143.patch.28a9274f560b@nixpkgs.nixlore.dev>
In-Reply-To: <489143@nixpkgs.nixlore.dev>
References: <489143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489143/commits/28a9274f560b33bd05365c4c47c6c0248b68a4bc
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/stalwart.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/mail/stalwart.nix b/nixos/modules/services/mail/stalwart.nix
index b2c9cf141f8e..9dfd5f2e480f 100644
--- a/nixos/modules/services/mail/stalwart.nix
+++ b/nixos/modules/services/mail/stalwart.nix
@@ -11,6 +11,7 @@ let
   useLegacyStorage = lib.versionOlder cfg.stateVersion "24.11";
   pre2605 = lib.versionOlder cfg.stateVersion "26.05";
   stalwartIdentifier = if pre2605 then "stalwart-mail" else "stalwart";
+  stalwartIdentifierText = ''if lib.versionOlder config.services.stalwart.stateVersion "26.05" then "stalwart-mail" else "stalwart"'';
 
   parsePorts =
     listeners:
@@ -65,6 +66,7 @@ in
     dataDir = lib.mkOption {
       type = lib.types.path;
       default = "/var/lib/${stalwartIdentifier}";
+      defaultText = lib.literalExpression "/var/lib/\${${stalwartIdentifierText}}";
       description = ''
         Data directory for stalwart
       '';
@@ -73,6 +75,7 @@ in
     user = lib.mkOption {
       type = lib.types.str;
       default = stalwartIdentifier;
+      defaultText = lib.literalExpression stalwartIdentifierText;
       description = ''
         User ownership of service
       '';
@@ -81,6 +84,7 @@ in
     group = lib.mkOption {
       type = lib.types.str;
       default = stalwartIdentifier;
+      defaultText = lib.literalExpression stalwartIdentifierText;
       description = ''
         Group ownership of service
       '';
