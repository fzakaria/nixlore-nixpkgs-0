From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] modules/image/repart: make inclusion without enable a noop
Date: Wed, 09 Sep 2026 10:31:47 +0000
Message-ID: <561557.patch.28e11f6fec06@nixpkgs.nixlore.dev>
In-Reply-To: <561557@nixpkgs.nixlore.dev>
References: <561557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561557/commits/28e11f6fec06ef845efe622100cde5c81e3d04b4
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For our internal modules, we impose the rule that inclusion of the
module must not change anything on its own in the config without
actually enabling/configuring the module. This property is not given
for the repart module and this propagates into our CI requiring ugly
exceptions.

Add an enable option to guard the config changes of the repart module
instead (just like other modules).
---
 .../installation/building-images-via-systemd-repart.chapter.md | 2 ++
 nixos/doc/manual/release-notes/rl-2611.section.md              | 2 ++
 nixos/modules/image/repart.nix                                 | 3 ++-
 nixos/tests/appliance-repart-image-verity-store.nix            | 2 ++
 nixos/tests/appliance-repart-image.nix                         | 2 ++
 5 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md b/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
index a9755e4bf752..3f2457dfbad1 100644
--- a/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
+++ b/nixos/doc/manual/installation/building-images-via-systemd-repart.chapter.md
@@ -15,6 +15,7 @@ An example of how to build an image:
   imports = [ "${modulesPath}/image/repart.nix" ];
 
   image.repart = {
+    enable = true;
     name = "image";
     partitions = {
       "esp" = {
@@ -148,6 +149,7 @@ in
       fileSystems."/".device = "/dev/disk/by-label/nixos";
 
       image.repart = {
+        enable = true;
         name = "image";
         partitions = {
           "esp" = {
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dac36352bdda..7712526c313c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -242,6 +242,8 @@
 
 - The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
 
+- The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
+
 - `services.selfoss.extraConfig` and `services.selfoss.database` have been removed in favor of the structured [](#opt-services.selfoss.settings) option. When moving the `database` options to `settings`, you should also switch to the upstream naming:
 
   - `type` → [`db_type`](#opt-services.selfoss.settings.db_type)
diff --git a/nixos/modules/image/repart.nix b/nixos/modules/image/repart.nix
index 97b096fe9230..64a031ab0532 100644
--- a/nixos/modules/image/repart.nix
+++ b/nixos/modules/image/repart.nix
@@ -131,6 +131,7 @@ in
   ];
 
   options.image.repart = {
+    enable = lib.mkEnableOption "systemd-repart boot image";
 
     name = lib.mkOption {
       type = lib.types.str;
@@ -313,7 +314,7 @@ in
 
   };
 
-  config = {
+  config = lib.mkIf cfg.enable {
     image.baseName =
       let
         version = config.image.repart.version;
diff --git a/nixos/tests/appliance-repart-image-verity-store.nix b/nixos/tests/appliance-repart-image-verity-store.nix
index c892b9eeda04..46c4c10bfcf1 100644
--- a/nixos/tests/appliance-repart-image-verity-store.nix
+++ b/nixos/tests/appliance-repart-image-verity-store.nix
@@ -27,6 +27,8 @@
       };
 
       image.repart = {
+        enable = true;
+
         verityStore = {
           enable = true;
           # by default the module works with systemd-boot, for simplicity this test directly boots the UKI
diff --git a/nixos/tests/appliance-repart-image.nix b/nixos/tests/appliance-repart-image.nix
index d78637734b8f..3b6c91fbece5 100644
--- a/nixos/tests/appliance-repart-image.nix
+++ b/nixos/tests/appliance-repart-image.nix
@@ -46,6 +46,8 @@ in
       };
 
       image.repart = {
+        enable = true;
+
         name = "appliance-gpt-image";
         # OVMF does not work with the default repart sector size of 4096
         sectorSize = 512;
