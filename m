From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/75] treewide: remove arg-skipping uses of const
Date: Mon, 22 Sep 2025 23:31:17 +0000
Message-ID: <445357.patch.a1a0035238f8@nixpkgs.nixlore.dev>
In-Reply-To: <445357@nixpkgs.nixlore.dev>
References: <445357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445357/commits/a1a0035238f8c915a0bd187db6b245d79178713c
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/fetchers.nix                                          | 2 +-
 nixos/modules/i18n/input-method/ibus.nix                  | 2 +-
 nixos/modules/services/mail/postfix.nix                   | 8 ++++----
 .../services/monitoring/grafana-image-renderer.nix        | 2 +-
 nixos/modules/services/networking/anubis.nix              | 2 +-
 nixos/modules/services/networking/hylafax/systemd.nix     | 2 +-
 nixos/modules/services/web-apps/kanboard.nix              | 2 +-
 nixos/modules/services/web-apps/nextcloud.nix             | 2 +-
 nixos/tests/networking/networkd-and-scripted.nix          | 6 +++---
 nixos/tests/networking/networkmanager.nix                 | 6 +++---
 pkgs/servers/nextcloud/notify_push.nix                    | 4 +---
 11 files changed, 18 insertions(+), 20 deletions(-)

diff --git a/lib/fetchers.nix b/lib/fetchers.nix
index c09dbc799103..2a2f0b5142f9 100644
--- a/lib/fetchers.nix
+++ b/lib/fetchers.nix
@@ -3,7 +3,7 @@
 let
   commonH = hashTypes: rec {
     hashNames = [ "hash" ] ++ hashTypes;
-    hashSet = lib.genAttrs hashNames (lib.const { });
+    hashSet = lib.genAttrs hashNames (_: { });
   };
 
   fakeH = {
diff --git a/nixos/modules/i18n/input-method/ibus.nix b/nixos/modules/i18n/input-method/ibus.nix
index aec11b2362fc..731f74aa920c 100644
--- a/nixos/modules/i18n/input-method/ibus.nix
+++ b/nixos/modules/i18n/input-method/ibus.nix
@@ -45,7 +45,7 @@ in
         example = lib.literalExpression "with pkgs.ibus-engines; [ mozc hangul ]";
         description =
           let
-            enginesDrv = lib.filterAttrs (lib.const lib.isDerivation) pkgs.ibus-engines;
+            enginesDrv = lib.filterAttrs (_: lib.isDerivation) pkgs.ibus-engines;
             engines = lib.concatStringsSep ", " (map (name: "`${name}`") (lib.attrNames enginesDrv));
           in
           "Enabled IBus engines. Available engines are: ${engines}.";
diff --git a/nixos/modules/services/mail/postfix.nix b/nixos/modules/services/mail/postfix.nix
index e69ddcb30866..1814f7c3cce8 100644
--- a/nixos/modules/services/mail/postfix.nix
+++ b/nixos/modules/services/mail/postfix.nix
@@ -235,7 +235,7 @@ let
         ""
       ];
 
-      masterCf = lib.mapAttrsToList (lib.const (lib.getAttr "rawEntry")) cfg.settings.master;
+      masterCf = lib.mapAttrsToList (_: (lib.getAttr "rawEntry")) cfg.settings.master;
 
       # A list of the maximum width of the columns across all lines and labels
       maxWidths =
@@ -254,14 +254,14 @@ let
           ]
           ++ (map (l: lib.init l ++ [ "" ]) masterCf);
         in
-        lib.foldr foldLine (lib.genList (lib.const 0) (lib.length labels)) lines;
+        lib.foldr foldLine (lib.genList (_: 0) (lib.length labels)) lines;
 
       # Pad a string with spaces from the right (opposite of fixedWidthString).
       pad =
         width: str:
         let
           padWidth = width - lib.stringLength str;
-          padding = lib.concatStrings (lib.genList (lib.const " ") padWidth);
+          padding = lib.concatStrings (lib.genList (_: " ") padWidth);
         in
         str + lib.optionalString (padWidth > 0) padding;
 
@@ -272,7 +272,7 @@ let
 
       formattedLabels =
         let
-          sep = "# " + lib.concatStrings (lib.genList (lib.const "=") (fullWidth + 5));
+          sep = "# " + lib.concatStrings (lib.genList (_: "=") (fullWidth + 5));
           lines = [
             sep
             (formatLine labels)
diff --git a/nixos/modules/services/monitoring/grafana-image-renderer.nix b/nixos/modules/services/monitoring/grafana-image-renderer.nix
index 57c4f377f440..c5dde2a1ac8d 100644
--- a/nixos/modules/services/monitoring/grafana-image-renderer.nix
+++ b/nixos/modules/services/monitoring/grafana-image-renderer.nix
@@ -127,7 +127,7 @@ in
     services.grafana-image-renderer.chromium = lib.mkDefault pkgs.chromium;
 
     services.grafana-image-renderer.settings = {
-      rendering = lib.mapAttrs (lib.const lib.mkDefault) {
+      rendering = lib.mapAttrs (_: lib.mkDefault) {
         chromeBin = "${cfg.chromium}/bin/chromium";
         verboseLogging = cfg.verbose;
         timezone = config.time.timeZone;
diff --git a/nixos/modules/services/networking/anubis.nix b/nixos/modules/services/networking/anubis.nix
index 968595d303d1..2192623c568d 100644
--- a/nixos/modules/services/networking/anubis.nix
+++ b/nixos/modules/services/networking/anubis.nix
@@ -264,7 +264,7 @@ in
         after = [ "network-online.target" ];
         wants = [ "network-online.target" ];
 
-        environment = lib.mapAttrs (lib.const (lib.generators.mkValueStringDefault { })) (
+        environment = lib.mapAttrs (_: (lib.generators.mkValueStringDefault { })) (
           lib.filterAttrs (_: v: v != null) (
             instance.settings
             // {
diff --git a/nixos/modules/services/networking/hylafax/systemd.nix b/nixos/modules/services/networking/hylafax/systemd.nix
index d0cc0f230278..d747304dcef9 100644
--- a/nixos/modules/services/networking/hylafax/systemd.nix
+++ b/nixos/modules/services/networking/hylafax/systemd.nix
@@ -270,6 +270,6 @@ in
 {
   config.systemd = mkIf cfg.enable {
     inherit sockets timers paths;
-    services = lib.mapAttrs (lib.const hardenService) (services // modemServices);
+    services = lib.mapAttrs (_: hardenService) (services // modemServices);
   };
 }
diff --git a/nixos/modules/services/web-apps/kanboard.nix b/nixos/modules/services/web-apps/kanboard.nix
index 6c12cb6e2bb7..ce2e86d26bda 100644
--- a/nixos/modules/services/web-apps/kanboard.nix
+++ b/nixos/modules/services/web-apps/kanboard.nix
@@ -8,7 +8,7 @@
 let
   cfg = config.services.kanboard;
 
-  toStringAttrs = lib.mapAttrs (lib.const toString);
+  toStringAttrs = lib.mapAttrs (_: toString);
 in
 {
   meta.maintainers = with lib.maintainers; [ yzx9 ];
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 98d829c1a827..835a1fb58bb9 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1082,7 +1082,7 @@ in
         );
 
         services.nextcloud.phpOptions = lib.mkMerge [
-          (lib.mapAttrs (lib.const lib.mkOptionDefault) defaultPHPSettings)
+          (lib.mapAttrs (_: lib.mkOptionDefault) defaultPHPSettings)
           {
             upload_max_filesize = cfg.maxUploadSize;
             post_max_size = cfg.maxUploadSize;
diff --git a/nixos/tests/networking/networkd-and-scripted.nix b/nixos/tests/networking/networkd-and-scripted.nix
index b75f82218a69..89f0a014e58c 100644
--- a/nixos/tests/networking/networkd-and-scripted.nix
+++ b/nixos/tests/networking/networkd-and-scripted.nix
@@ -1449,8 +1449,8 @@ let
   };
 
 in
-lib.mapAttrs (lib.const (
-  attrs:
+lib.mapAttrs (
+  _: attrs:
   makeTest (
     attrs
     // {
@@ -1458,4 +1458,4 @@ lib.mapAttrs (lib.const (
       meta.maintainers = with lib.maintainers; [ rnhmjoj ];
     }
   )
-)) testCases
+) testCases
diff --git a/nixos/tests/networking/networkmanager.nix b/nixos/tests/networking/networkmanager.nix
index 320aa86cd04d..fe85257caee5 100644
--- a/nixos/tests/networking/networkmanager.nix
+++ b/nixos/tests/networking/networkmanager.nix
@@ -182,8 +182,8 @@ let
     };
   };
 in
-lib.mapAttrs (lib.const (
-  attrs:
+lib.mapAttrs (
+  _: attrs:
   makeTest (
     attrs
     // {
@@ -194,4 +194,4 @@ lib.mapAttrs (lib.const (
 
     }
   )
-)) testCases
+) testCases
diff --git a/pkgs/servers/nextcloud/notify_push.nix b/pkgs/servers/nextcloud/notify_push.nix
index bcd148dce727..f0d595fc1b94 100644
--- a/pkgs/servers/nextcloud/notify_push.nix
+++ b/pkgs/servers/nextcloud/notify_push.nix
@@ -48,9 +48,7 @@ rustPlatform.buildRustPackage rec {
       };
     };
     tests =
-      lib.filterAttrs (
-        key: lib.const (lib.hasPrefix "with-postgresql-and-redis" key)
-      ) nixosTests.nextcloud
+      lib.filterAttrs (key: _: lib.hasPrefix "with-postgresql-and-redis" key) nixosTests.nextcloud
       // {
         inherit test_client;
       };
