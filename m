From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobuilder: 3.3.1 -> 3.4.0
Date: Tue, 29 Sep 2026 23:11:25 +0000
Message-ID: <568423.patch.623ac7364316@nixpkgs.nixlore.dev>
In-Reply-To: <568423@nixpkgs.nixlore.dev>
References: <568423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568423/commits/623ac7364316a57f089f6bb66c82b85466b53789
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/lxc/distrobuilder/releases/tag/v3.4.0
---
 .../di/distrobuilder/nixos-generator.patch    | 58 +++++++++----------
 pkgs/by-name/di/distrobuilder/package.nix     |  6 +-
 2 files changed, 32 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/di/distrobuilder/nixos-generator.patch b/pkgs/by-name/di/distrobuilder/nixos-generator.patch
index bb32e11c00c7..7a1b0e20636b 100644
--- a/pkgs/by-name/di/distrobuilder/nixos-generator.patch
+++ b/pkgs/by-name/di/distrobuilder/nixos-generator.patch
@@ -1,7 +1,7 @@
-diff --git i/distrobuilder/lxc.generator w/distrobuilder/lxc.generator
-index f7692af..f617b89 100644
---- i/distrobuilder/lxc.generator
-+++ w/distrobuilder/lxc.generator
+diff --git a/distrobuilder/lxc.generator b/distrobuilder/lxc.generator
+index fc41e6b..a80b181 100644
+--- a/distrobuilder/lxc.generator
++++ b/distrobuilder/lxc.generator
 @@ -16,16 +16,6 @@ is_lxc_privileged_container() {
  	grep -qw 4294967295$ /proc/self/uid_map
  }
@@ -79,7 +79,7 @@ index f7692af..f617b89 100644
  
  	mkdir -p /run/systemd/system/systemd-udev-trigger.service.d
  	cat <<-EOF > /run/systemd/system/systemd-udev-trigger.service.d/zzz-lxc-override.conf
-@@ -143,52 +89,40 @@ fix_systemd_udev_trigger() {
+@@ -143,20 +89,6 @@ fix_systemd_udev_trigger() {
  		EOF
  }
  
@@ -97,20 +97,21 @@ index f7692af..f617b89 100644
 -		EOF
 -}
 -
- ## Main logic
- # Exit immediately if not an Incus/LXC container
+ fix_dbus_apparmor() {
+ 	dropin="/etc/dbus-1/system.d/zzz-lxc-disable-apparmor.conf"
+ 
+@@ -189,33 +121,30 @@ fix_dbus_apparmor() {
  is_lxc_container || exit 0
  
  # Determine systemd version
 -SYSTEMD=""
 -for path in /usr/lib/systemd/systemd /lib/systemd/systemd; do
 -	[ -x "${path}" ] || continue
-+SYSTEMD="$(/run/current-system/sw/lib/systemd/systemd --version | head -n1 | cut -d' ' -f2 | cut -d'~' -f1)"
- 
+-
 -	SYSTEMD="$("${path}" --version | head -n1 | cut -d' ' -f2 | cut -d'~' -f1)"
 -	break
 -done
- 
+-
 -# Apply systemd overrides
 -if [ "${SYSTEMD}" -ge 244 ]; then
 -	fix_systemd_override_unit system/service
@@ -120,32 +121,31 @@ index f7692af..f617b89 100644
 -		fix_systemd_override_unit "${service_file}"
 -	done
 -fi
- 
+-
 -# Workarounds for unprivileged containers.
 -if ! is_lxc_privileged_container; then
 -	fix_ro_paths systemd-networkd.service
 -	fix_ro_paths systemd-resolved.service
-+
++SYSTEMD="$(/run/current-system/sw/lib/systemd/systemd --version | head -n1 | cut -d' ' -f2 | cut -d'~' -f1)"
 +# Overriding some systemd features is only needed if security.nesting=false
 +# in which case, /dev/.lxc will be missing
 +# Adding this conditional back for NixOS as we do not have the reported
 +# problems, and the overrides could reduce potential service hardening
 +if [ ! -d /dev/.lxc ]; then
-+  # Apply systemd overrides
-+  if [ "${SYSTEMD}" -ge 244 ]; then
-+    fix_systemd_override_unit system/service
-+  else
-+    # Setup per-unit overrides
-+    find /lib/systemd /etc/systemd /run/systemd /usr/lib/systemd -name "*.service" -type f | sed 's#/\(lib\|etc\|run\|usr/lib\)/systemd/##g'| while read -r service_file; do
-+      fix_systemd_override_unit "${service_file}"
-+    done
-+  fi
-+
-+  # Workarounds for unprivileged containers.
-+  if ! is_lxc_privileged_container; then
-+    fix_ro_paths systemd-networkd.service
-+    fix_ro_paths systemd-resolved.service
-+  fi
++	# Apply systemd overrides
++	if [ "${SYSTEMD}" -ge 244 ]; then
++		fix_systemd_override_unit system/service
++	else
++		# Setup per-unit overrides
++		find /lib/systemd /etc/systemd /run/systemd /usr/lib/systemd -name "*.service" -type f | sed 's#/\(lib\|etc\|run\|usr/lib\)/systemd/##g'| while read -r service_file; do
++			fix_systemd_override_unit "${service_file}"
++		done
++	fi
++	# Workarounds for unprivileged containers.
++	if ! is_lxc_privileged_container; then
++	  fix_ro_paths systemd-networkd.service
++	  fix_ro_paths systemd-resolved.service
++	fi
  fi
  
  # Ignore failures on some units.
@@ -154,7 +154,7 @@ index f7692af..f617b89 100644
  
  # Fix issues with /run not being writable.
  fix_ro_run systemd-nsresourced.service
-@@ -221,11 +155,6 @@ if [ -d /etc/udev ]; then
+@@ -255,11 +184,6 @@ if [ -d /etc/udev ]; then
  		EOF
  fi
  
@@ -166,7 +166,7 @@ index f7692af..f617b89 100644
  # Allow masking units created by the lxc system-generator.
  for d in /etc/systemd/system /usr/lib/systemd/system /lib/systemd/system; do
  	if ! [ -d "${d}" ]; then
-@@ -247,7 +176,7 @@ if [ "${SYSTEMD}" -ge 258 ]; then
+@@ -281,7 +205,7 @@ if [ "${SYSTEMD}" -ge 258 ]; then
  	cat <<-EOF > /run/systemd/system/console-getty.service.d/override.conf
  		[Service]
  		ExecStart=
diff --git a/pkgs/by-name/di/distrobuilder/package.nix b/pkgs/by-name/di/distrobuilder/package.nix
index f0b242a5c4c5..3b8e7f8d16bf 100644
--- a/pkgs/by-name/di/distrobuilder/package.nix
+++ b/pkgs/by-name/di/distrobuilder/package.nix
@@ -35,15 +35,15 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "distrobuilder";
-  version = "3.3.1";
+  version = "3.4.0";
 
-  vendorHash = "sha256-7dYfY6u8URJDMADY6yTW2SjOeSiRwqIh7oxUup6BHMg=";
+  vendorHash = "sha256-ipKwCeUNVgtkQTPOB5lze2SFaktClUr+4+c0uLX5J/w=";
 
   src = fetchFromGitHub {
     owner = "lxc";
     repo = "distrobuilder";
     tag = "v${finalAttrs.version}";
-    sha256 = "sha256-l9HtpeG4BSN9saDsNaF9uyOJbHGyLN0PwJ728IJfN/s=";
+    sha256 = "sha256-dcRUUHpaqNCq4eld+anVrGKywJNpZLJYu3WtERlP3Ps=";
   };
 
   buildInputs = bins;
