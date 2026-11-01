From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/oci-image, nixos/oci-common: keep as deprecated aliases
Date: Sun, 01 Nov 2026 10:47:04 +0000
Message-ID: <581706.patch.da3a47bb139a@nixpkgs.nixlore.dev>
In-Reply-To: <581706@nixpkgs.nixlore.dev>
References: <581706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581706/commits/da3a47bb139ac4ec90ad30b101afbd47e727d588
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An image built from `oci-image.nix` has a `/etc/nixos/configuration.nix`
that imports `virtualisation/oci-common.nix`, and configurations that
exist already import `virtualisation/oci-image.nix`. Keep these files,
and the image variant `oci`, as aliases of the `oracle-cloud-infra`
modules. The files give a warning when 26.11 is the oldest supported
release.

Assisted-by: Claude:claude-opus-5-5
---
 nixos/doc/manual/release-notes/rl-2611.section.md |  2 ++
 nixos/modules/image/images.nix                    |  2 ++
 nixos/modules/virtualisation/oci-common.nix       | 12 ++++++++++++
 nixos/modules/virtualisation/oci-image.nix        | 12 ++++++++++++
 4 files changed, 28 insertions(+)
 create mode 100644 nixos/modules/virtualisation/oci-common.nix
 create mode 100644 nixos/modules/virtualisation/oci-image.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 27f023a143ee..97896d662db8 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -533,6 +533,8 @@
 
 - `programs.regreet` has been renamed to `services.displayManager.regreet`.
 
+- The NixOS modules for Oracle Cloud Infrastructure now use the name `oracle-cloud-infra`, because "OCI" also refers to the Open Container Initiative (`virtualisation.oci-containers`). The image variant `oci` of `nixos-rebuild build-image` is now `oracle-cloud-infra`, `system.build.OCIImage` is now `system.build.oracleCloudInfraImage`, and the modules `virtualisation/oci-image.nix` and `virtualisation/oci-common.nix` are now `virtualisation/oracle-cloud-infra-image.nix` and `virtualisation/oracle-cloud-infra-common.nix`. The old names stay as deprecated aliases. Images that exist already import `virtualisation/oci-common.nix` from {file}`/etc/nixos/configuration.nix`, thus change that import to `virtualisation/oracle-cloud-infra-common.nix`.
+
 - [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
 
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
diff --git a/nixos/modules/image/images.nix b/nixos/modules/image/images.nix
index 9215cea004d6..4a2e94474ad7 100644
--- a/nixos/modules/image/images.nix
+++ b/nixos/modules/image/images.nix
@@ -18,6 +18,8 @@ let
     linode = ../virtualisation/linode-image.nix;
     lxc = ../virtualisation/lxc-container.nix;
     lxc-metadata = ../virtualisation/lxc-image-metadata.nix;
+    # Deprecated alias of `oracle-cloud-infra`.
+    oci = ../virtualisation/oci-image.nix;
     openstack = ../../maintainers/scripts/openstack/openstack-image.nix;
     openstack-zfs = ../../maintainers/scripts/openstack/openstack-image-zfs.nix;
     oracle-cloud-infra = ../virtualisation/oracle-cloud-infra-image.nix;
diff --git a/nixos/modules/virtualisation/oci-common.nix b/nixos/modules/virtualisation/oci-common.nix
new file mode 100644
index 000000000000..fb6d971fbe4d
--- /dev/null
+++ b/nixos/modules/virtualisation/oci-common.nix
@@ -0,0 +1,12 @@
+# Deprecated alias of `./oracle-cloud-infra-common.nix`.
+# "OCI" also refers to the Open Container Initiative, see `./oci-containers.nix`.
+{ lib, ... }:
+{
+  imports = [ ./oracle-cloud-infra-common.nix ];
+
+  warnings = lib.optional (lib.oldestSupportedReleaseIsAtLeast 2611) ''
+    The module <nixpkgs/nixos/modules/virtualisation/oci-common.nix> was renamed to
+    <nixpkgs/nixos/modules/virtualisation/oracle-cloud-infra-common.nix>.
+    Update the imports of your configuration.
+  '';
+}
diff --git a/nixos/modules/virtualisation/oci-image.nix b/nixos/modules/virtualisation/oci-image.nix
new file mode 100644
index 000000000000..4ea29ea7fe69
--- /dev/null
+++ b/nixos/modules/virtualisation/oci-image.nix
@@ -0,0 +1,12 @@
+# Deprecated alias of `./oracle-cloud-infra-image.nix`.
+# "OCI" also refers to the Open Container Initiative, see `./oci-containers.nix`.
+{ lib, ... }:
+{
+  imports = [ ./oracle-cloud-infra-image.nix ];
+
+  warnings = lib.optional (lib.oldestSupportedReleaseIsAtLeast 2611) ''
+    The module <nixpkgs/nixos/modules/virtualisation/oci-image.nix> was renamed to
+    <nixpkgs/nixos/modules/virtualisation/oracle-cloud-infra-image.nix>.
+    Update the imports of your configuration.
+  '';
+}
