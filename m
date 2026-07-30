From: "Juan C Nuno" <juancnuno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] nixos/version: Handle the other attributes
Date: Thu, 30 Jul 2026 22:40:45 +0000
Message-ID: <547573.patch.0e49ad90f4ac@nixpkgs.nixlore.dev>
In-Reply-To: <547573@nixpkgs.nixlore.dev>
References: <547573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547573/commits/0e49ad90f4ac557124cc6677c19166ffff9c2565
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Handle the other optional attributes like IMAGE_VERSION
---
 nixos/modules/misc/version.nix | 21 ++++++++++-----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
index 7b523522852d..b61e00d647b2 100644
--- a/nixos/modules/misc/version.nix
+++ b/nixos/modules/misc/version.nix
@@ -14,7 +14,6 @@ let
     concatStringsSep
     mapAttrsToList
     toLower
-    optionalString
     literalExpression
     match
     mkRenamedOptionModule
@@ -39,7 +38,7 @@ let
     {
       NAME = "${cfg.distroName}";
       ID = "${cfg.distroId}";
-      ID_LIKE = optionalString (!isNixos) "nixos";
+      ${optionalAttr (!isNixos) "ID_LIKE"} = "nixos";
       VENDOR_NAME = cfg.vendorName;
       VERSION = "${cfg.release} (${cfg.codeName})";
       VERSION_CODENAME = toLower cfg.codeName;
@@ -48,16 +47,16 @@ let
       PRETTY_NAME = "${cfg.distroName} ${cfg.release} (${cfg.codeName})";
       CPE_NAME = "cpe:/o:${cfg.vendorId}:${cfg.distroId}:${cfg.release}";
       LOGO = "nix-snowflake";
-      HOME_URL = optionalString isNixos "https://nixos.org/";
-      VENDOR_URL = optionalString isNixos "https://nixos.org/";
-      DOCUMENTATION_URL = optionalString isNixos "https://nixos.org/learn.html";
-      SUPPORT_URL = optionalString isNixos "https://nixos.org/community.html";
-      BUG_REPORT_URL = optionalString isNixos "https://github.com/NixOS/nixpkgs/issues";
-      ANSI_COLOR = optionalString isNixos "0;38;2;126;186;228";
-      IMAGE_ID = optionalString (config.system.image.id != null) config.system.image.id;
+      ${optionalAttr isNixos "HOME_URL"} = "https://nixos.org/";
+      ${optionalAttr isNixos "VENDOR_URL"} = "https://nixos.org/";
+      ${optionalAttr isNixos "DOCUMENTATION_URL"} = "https://nixos.org/learn.html";
+      ${optionalAttr isNixos "SUPPORT_URL"} = "https://nixos.org/community.html";
+      ${optionalAttr isNixos "BUG_REPORT_URL"} = "https://github.com/NixOS/nixpkgs/issues";
+      ${optionalAttr isNixos "ANSI_COLOR"} = "0;38;2;126;186;228";
+      ${optionalAttr (config.system.image.id != null) "IMAGE_ID"} = config.system.image.id;
       ${optionalAttr (config.system.image.version != null) "IMAGE_VERSION"} = config.system.image.version;
-      VARIANT = optionalString (cfg.variantName != null) cfg.variantName;
-      VARIANT_ID = optionalString (cfg.variant_id != null) cfg.variant_id;
+      ${optionalAttr (cfg.variantName != null) "VARIANT"} = cfg.variantName;
+      ${optionalAttr (cfg.variant_id != null) "VARIANT_ID"} = cfg.variant_id;
       DEFAULT_HOSTNAME = config.system.nixos.distroId;
     }
     // cfg.extraOSReleaseArgs;
