From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos/modules/profiles: remove with lib
Date: Sat, 27 Sep 2025 16:23:12 +0000
Message-ID: <446700.patch.bd84297c70a1@nixpkgs.nixlore.dev>
In-Reply-To: <446700@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700/commits/bd84297c70a1ff34661d2bde895f2bb1e5fe9478
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/clone-config.nix       | 19 ++++++++-----------
 .../modules/profiles/installation-device.nix  | 19 ++++++++-----------
 2 files changed, 16 insertions(+), 22 deletions(-)

diff --git a/nixos/modules/profiles/clone-config.nix b/nixos/modules/profiles/clone-config.nix
index 2c6377e65c88..f727a09929d8 100644
--- a/nixos/modules/profiles/clone-config.nix
+++ b/nixos/modules/profiles/clone-config.nix
@@ -5,9 +5,6 @@
   modules,
   ...
 }:
-
-with lib;
-
 let
 
   # Location of the repository on the harddrive
@@ -19,20 +16,20 @@ let
     let
       s = toString path;
     in
-    removePrefix nixosPath s != s;
+    lib.removePrefix nixosPath s != s;
 
   # Copy modules given as extra configuration files.  Unfortunately, we
   # cannot serialized attribute set given in the list of modules (that's why
   # you should use files).
   moduleFiles =
     # FIXME: use typeOf (Nix 1.6.1).
-    filter (x: !isAttrs x && !lib.isFunction x) modules;
+    lib.filter (x: !lib.isAttrs x && !lib.isFunction x) modules;
 
   # Partition module files because between NixOS and non-NixOS files.  NixOS
   # files may change if the repository is updated.
   partitionedModuleFiles =
     let
-      p = partition isNixOSFile moduleFiles;
+      p = lib.partition isNixOSFile moduleFiles;
     in
     {
       nixos = p.right;
@@ -43,7 +40,7 @@ let
   # device configuration could be rebuild.
   relocatedModuleFiles =
     let
-      relocateNixOS = path: "<nixpkgs/nixos" + removePrefix nixosPath (toString path) + ">";
+      relocateNixOS = path: "<nixpkgs/nixos" + lib.removePrefix nixosPath (toString path) + ">";
     in
     {
       nixos = map relocateNixOS partitionedModuleFiles.nixos;
@@ -72,7 +69,7 @@ in
 
   options = {
 
-    installer.cloneConfig = mkOption {
+    installer.cloneConfig = lib.mkOption {
       default = true;
       description = ''
         Try to clone the installation-device configuration by re-using it's
@@ -80,7 +77,7 @@ in
       '';
     };
 
-    installer.cloneConfigIncludes = mkOption {
+    installer.cloneConfigIncludes = lib.mkOption {
       default = [ ];
       example = [ "./nixos/modules/hardware/network/rt73.nix" ];
       description = ''
@@ -88,7 +85,7 @@ in
       '';
     };
 
-    installer.cloneConfigExtra = mkOption {
+    installer.cloneConfigExtra = lib.mkOption {
       default = "";
       description = ''
         Extra text to include in the cloned configuration.nix included in this
@@ -105,7 +102,7 @@ in
       # Provide a mount point for nixos-install.
       mkdir -p /mnt
 
-      ${optionalString config.installer.cloneConfig ''
+      ${lib.optionalString config.installer.cloneConfig ''
         # Provide a configuration for the CD/DVD itself, to allow users
         # to run nixos-rebuild to change the configuration of the
         # running system on the CD/DVD.
diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
index 3865613da23c..cd141b5a4e8b 100644
--- a/nixos/modules/profiles/installation-device.nix
+++ b/nixos/modules/profiles/installation-device.nix
@@ -5,9 +5,6 @@
   lib,
   ...
 }:
-
-with lib;
-
 {
   imports = [
     # Enable devices which are usually scanned, because we don't know the
@@ -28,10 +25,10 @@ with lib;
     system.nixos.variant_id = lib.mkDefault "installer";
 
     # Enable in installer, even if the minimal profile disables it.
-    documentation.enable = mkImageMediaOverride true;
+    documentation.enable = lib.mkImageMediaOverride true;
 
     # Show the manual.
-    documentation.nixos.enable = mkImageMediaOverride true;
+    documentation.nixos.enable = lib.mkImageMediaOverride true;
 
     # Use less privileged nixos user
     users.users.nixos = {
@@ -53,8 +50,8 @@ with lib;
 
     # Allow passwordless sudo from nixos user
     security.sudo = {
-      enable = mkDefault true;
-      wheelNeedsPassword = mkImageMediaOverride false;
+      enable = lib.mkDefault true;
+      wheelNeedsPassword = lib.mkImageMediaOverride false;
     };
 
     # Automatically log in at the virtual consoles.
@@ -70,7 +67,7 @@ with lib;
 
       To set up a wireless connection, run `nmtui`.
     ''
-    + optionalString config.services.xserver.enable ''
+    + lib.optionalString config.services.xserver.enable ''
 
       Type `sudo systemctl start display-manager' to
       start the graphical user interface.
@@ -82,8 +79,8 @@ with lib;
     # installation device for head-less systems i.e. arm boards by manually
     # mounting the storage in a different system.
     services.openssh = {
-      enable = mkDefault true;
-      settings.PermitRootLogin = mkDefault "yes";
+      enable = lib.mkDefault true;
+      settings.PermitRootLogin = lib.mkDefault "yes";
     };
 
     # Provide networkmanager for easy network configuration.
@@ -120,7 +117,7 @@ with lib;
     # Show all debug messages from the kernel but don't log refused packets
     # because we have the firewall enabled. This makes installs from the
     # console less cumbersome if the machine has a public IP.
-    networking.firewall.logRefusedConnections = mkDefault false;
+    networking.firewall.logRefusedConnections = lib.mkDefault false;
 
     # Prevent installation media from evacuating persistent storage, as their
     # var directory is not persistent and it would thus result in deletion of
