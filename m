From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/virtualbox-host: drop KVM support
Date: Tue, 29 Sep 2026 08:55:47 +0000
Message-ID: <568184.patch.5eb13dd90ea0@nixpkgs.nixlore.dev>
In-Reply-To: <568184@nixpkgs.nixlore.dev>
References: <568184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568184/commits/5eb13dd90ea07d434d5456ba36a6b34c4ce1c9c4
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... because there is no recent version of the patchset available.
---
 doc/release-notes/rl-2611.section.md          |  2 +
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../virtualisation/virtualbox-host.nix        | 42 +++++--------------
 .../virtualization/virtualbox/default.nix     | 28 +++----------
 pkgs/top-level/all-packages.nix               |  6 ---
 5 files changed, 20 insertions(+), 60 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 75afdea035ed..67575d21a7f8 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -84,6 +84,8 @@
 
 - `python3Packages.django-health-check` has been updated to major version 4. See its [migration guide](https://codingjoe.dev/django-health-check/migrate-to-v4/) and [changelog](https://github.com/codingjoe/django-health-check/releases/tag/4.0.0) for breaking changes.
 
+- `virtualboxKvm` hsa been removed because there is no current version of the required patch.
+
 - `jmtpfs` has been removed due to lack of maintenance and fuse3 support.
 
 - `postgresqlPackages.anonymizer` has been updated from 2.4.1 to 3.2.2. The extension must be dropped and recreated, and masking no longer runs as a superuser. See the [upgrade notes](https://postgresql-anonymizer.readthedocs.io/en/stable/UPGRADE/) for details. `pg-dump-anon` has been removed as it was removed upstream. Use `pg_dump` with a masked role instead.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d8f5a489908f..d0d07c2604a8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -236,6 +236,8 @@
   and [containers-registries.conf(5)](https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md)
   to migrate to the new configuration format.
 
+- `virtualisation.virtualbox.host.enableKvm` together with `pkgs.virtualboxKvm` have been removed because there is no current version of the required patchset.
+
 - When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
 
 - String values passed to `services.phpfpm.settings`, `services.phpfpm.pools.<name>.phpEnv`, and `services.phpfpm.pools.<name>.settings` are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
diff --git a/nixos/modules/virtualisation/virtualbox-host.nix b/nixos/modules/virtualisation/virtualbox-host.nix
index 56ba741dc2e4..df8cbef0d7f5 100644
--- a/nixos/modules/virtualisation/virtualbox-host.nix
+++ b/nixos/modules/virtualisation/virtualbox-host.nix
@@ -12,7 +12,6 @@ let
       enableHardening
       headless
       enableWebService
-      enableKvm
       ;
     extensionPack = if cfg.enableExtensionPack then pkgs.virtualboxExtpack else null;
   };
@@ -24,6 +23,12 @@ let
 in
 
 {
+  imports = [
+    (lib.mkRemovedOptionModule [ "virtualisation" "virtualbox" "host" "enableKvm" ] ''
+      Support for the VirtualBox KVM patch has been removed because there is no current version available.
+    '')
+  ];
+
   options.virtualisation.virtualbox.host = {
     enable = lib.mkEnableOption "VirtualBox" // {
       description = ''
@@ -88,19 +93,6 @@ in
         Build VirtualBox web service tool (vboxwebsrv) to allow managing VMs via other webpage frontend tools. Useful for headless servers.
       '';
     };
-
-    enableKvm = lib.mkOption {
-      type = lib.types.bool;
-      default = false;
-      description = ''
-        Enable KVM support for VirtualBox. This increases compatibility with Linux kernel versions, because the VirtualBox kernel modules
-        are not required.
-
-        This option is incompatible with `addNetworkInterface`.
-
-        Note: This is experimental. Please check <https://github.com/cyberus-technology/virtualbox-kvm/issues>.
-      '';
-    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -147,17 +139,11 @@ in
           SUBSYSTEM=="usb", ACTION=="add", ENV{DEVTYPE}=="usb_device", RUN+="${virtualbox}/libexec/virtualbox/VBoxCreateUSBNode.sh $major $minor $attr{bDeviceClass}"
           SUBSYSTEM=="usb_device", ACTION=="remove", RUN+="${virtualbox}/libexec/virtualbox/VBoxCreateUSBNode.sh --remove $major $minor"
           SUBSYSTEM=="usb", ACTION=="remove", ENV{DEVTYPE}=="usb_device", RUN+="${virtualbox}/libexec/virtualbox/VBoxCreateUSBNode.sh --remove $major $minor"
+          KERNEL=="vboxdrv",    OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
+          KERNEL=="vboxdrvu",   OWNER="root", GROUP="root",      MODE="0666", TAG+="systemd"
+          KERNEL=="vboxnetctl", OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
         '';
-      }
-      (lib.mkIf cfg.enableKvm {
-        assertions = [
-          {
-            assertion = !cfg.addNetworkInterface;
-            message = "VirtualBox KVM only supports standard NAT networking for VMs. Please turn off virtualisation.virtualbox.host.addNetworkInterface.";
-          }
-        ];
-      })
-      (lib.mkIf (!cfg.enableKvm) {
+
         boot.kernelModules = [
           "vboxdrv"
           "vboxnetadp"
@@ -175,14 +161,8 @@ in
               "kvm.enable_virt_at_load=0"
             ];
 
-        services.udev.extraRules = ''
-          KERNEL=="vboxdrv",    OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
-          KERNEL=="vboxdrvu",   OWNER="root", GROUP="root",      MODE="0666", TAG+="systemd"
-          KERNEL=="vboxnetctl", OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
-        '';
-
         # Since we lack the right setuid/setcap binaries, set up a host-only network by default.
-      })
+      }
       (lib.mkIf cfg.addNetworkInterface {
         systemd.services.vboxnet0 = {
           description = "VirtualBox vboxnet0 Interface";
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index d3044d5e5ab4..976b624c7d9c 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -61,7 +61,6 @@
   headless ? false,
   enable32bitGuests ? true,
   enableWebService ? false,
-  enableKvm ? false,
   extraConfigureFlags ? "",
 }:
 
@@ -76,14 +75,6 @@ let
   virtualboxSubVersion = "";
   virtualboxSha256 = "06db4060caadc70346335c0a731ca6667cdabf206de289c64f3f96f2d341b9d0";
 
-  kvmPatchVboxVersion = "7.2.6";
-  kvmPatchVersion = "20260201";
-  kvmPatchHash = "sha256-pq4DPLwHRRAMJjmfXympDxJK9+d+LwTOxBqxAm0pl3o=";
-
-  # The KVM build is not compatible to VirtualBox's kernel modules. So don't export
-  # modsrc at all.
-  withModsrc = !enableKvm;
-
   virtualboxGuestAdditionsIso = callPackage ./guest-additions-iso {
     inherit virtualboxVersion;
   };
@@ -113,8 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
     virtualboxVersion
     virtualboxSubVersion
     virtualboxSha256
-    kvmPatchVersion
-    kvmPatchHash
     virtualboxGuestAdditionsIso
     ;
 
@@ -123,7 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = finalAttrs.virtualboxSha256;
   };
 
-  outputs = [ "out" ] ++ optional withModsrc "modsrc";
+  outputs = [
+    "out"
+    "modsrc"
+  ];
 
   nativeBuildInputs = [
     pkg-config
@@ -245,13 +237,6 @@ stdenv.mkDerivation (finalAttrs: {
         qtPluginPath = "${qtbase}/bin/${qtbase.qtPluginPrefix}:${qtsvg}/bin/${qtbase.qtPluginPrefix}:${qtwayland}/bin/${qtbase.qtPluginPrefix}";
       }
     )
-    # While the KVM patch should not break any other behavior if --with-kvm is not specified,
-    # we don't take any chances and only apply it if people actually want to use KVM support.
-    ++ optional enableKvm (fetchpatch {
-      name = "virtualbox-${finalAttrs.virtualboxVersion}-kvm-dev-${finalAttrs.kvmPatchVersion}.patch";
-      url = "https://github.com/cyberus-technology/virtualbox-kvm/releases/download/dev-${finalAttrs.kvmPatchVersion}/kvm-backend-${kvmPatchVboxVersion}-dev-${finalAttrs.kvmPatchVersion}.patch";
-      hash = finalAttrs.kvmPatchHash;
-    })
     ++ [
       ./qt-dependency-paths.patch
       # https://github.com/NixOS/nixpkgs/issues/123851
@@ -311,7 +296,6 @@ stdenv.mkDerivation (finalAttrs: {
       ${optionalString (!enable32bitGuests) "--disable-vmmraw"} \
       ${optionalString enableWebService "--enable-webservice"} \
       ${optionalString (open-watcom-bin != null) "--with-ow-dir=${open-watcom-bin}"} \
-      ${optionalString enableKvm "--with-kvm"} \
       ${extraConfigureFlags} \
       --disable-kmods
     sed -e 's@PKG_CONFIG_PATH=.*@PKG_CONFIG_PATH=${glib.dev}/lib/pkgconfig@' \
@@ -374,9 +358,7 @@ stdenv.mkDerivation (finalAttrs: {
       ln -sv $libexec/nls "$out/share/virtualbox/nls"
     ''}
 
-    ${optionalString withModsrc ''
-      cp -rv out/linux.*/${finalAttrs.buildType}/bin/src "$modsrc"
-    ''}
+    cp -rv out/linux.*/${finalAttrs.buildType}/bin/src "$modsrc"
 
     mkdir -p "$out/share/virtualbox"
     cp -rv src/VBox/Main/UnattendedTemplates "$out/share/virtualbox"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cd695a49d734..94f61b3749fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9361,12 +9361,6 @@ with pkgs;
     open-watcom-bin = null;
   };
 
-  virtualboxKvm = lowPrio (
-    virtualbox.override {
-      enableKvm = true;
-    }
-  );
-
   virtualboxHardened = lowPrio (
     virtualbox.override {
       enableHardening = true;
