From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] nixos/metube: renamed openPorts to openFirewall
Date: Fri, 10 Apr 2026 22:39:44 +0000
Message-ID: <508774.patch.731780889b12@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/731780889b1240977661c2a26eb72c406e841963
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2605.section.md  |  4 ----
 .../doc/manual/release-notes/rl-2611.section.md  | 16 ++++++++++------
 nixos/modules/services/web-apps/metube.nix       |  4 ++--
 3 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 234617e1be9a..bdcff411e46c 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -123,10 +123,6 @@
 
 - [pyroscope](https://github.com/grafana/pyroscope), a continuous profiling platform that allows for performance debugging. Available as [services.pyroscope](#opt-services.pyroscope.enable).
 
-- [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as `services.displayManager.dms-greeter`.
-
-- [metube](https://github.com/alexta69/metube), a self-hosted video downloader for YouTube and other sites. Available as [services.metube](#opt-services.metube.enable).
-
 - [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
 
 - [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as `programs.dsearch`.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c2a9f0ec139e..dd56a9b85bbf 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -11,7 +11,7 @@
   instead.
 
   This affects for example users who pull Nixpkgs as a flake input from
-  https://channels.nixos.org:
+  <https://channels.nixos.org>:
 
   ```diff
   -nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.xz";
@@ -95,6 +95,8 @@
 
 - [Yopass](https://yopass.se/), a secure way to share secrets, passwords and files. Available as [services.yopass](#opt-services.yopass.enable).
 
+- [metube](https://github.com/alexta69/metube), a self-hosted video downloader for YouTube and other sites. Available as [services.metube](#opt-services.metube.enable).
+
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
@@ -344,8 +346,8 @@
   In particular, `lego renew` has been replaced by the renewal mode of `lego run`.
   The certificate identifiers formed by `domain` and `extraDomainNames` must be unique and canonical to avoid repeated renewals. Use IDNA A-labels for internationalized domain names and RFC 5952 notation for IPv6 addresses.
   The `security.acme.*.dnsPropagationCheck` option has been split into two options:
-    - `security.acme.*.dnsAuthoritativePropagationCheck` checks propagation by querying the zone's authoritative nameservers directly.
-    - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
+  - `security.acme.*.dnsAuthoritativePropagationCheck` checks propagation by querying the zone's authoritative nameservers directly.
+  - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
   Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
 
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
@@ -370,7 +372,7 @@
     Existing containers using `slirp4netns` must be migrated using `podman system migrate`.
   - Configuration was rewritten and now follows the [UAPI.6 Configuration Files Specification](https://uapi-group.org/specifications/specs/configuration_files_specification/).
 
-    See https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md.
+    See <https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md>.
 
     Configuration files are now split into common, rootful and rootless versions.
     `virtualisation.containers` was updated to support the new configuration format.
@@ -378,7 +380,7 @@
     Configurations which set `graphroot` or `runroot` must move these from the common configuration to the rootful config
     because rootless podman reads this configuration now as well.
   - Upgrading with `nixos-rebuild boot` and rebooting is recommended, to complete the BoltDB migration and drop stale iptables rules.
-  - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
+  - See upstream release notes: <https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600>
 
 - `virtualisation.podman.enable` now sets a default stable path for the init binary used by podman.
   This prevents containers using `--init` to break between updates.
@@ -650,6 +652,7 @@
 
 - The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`program.fish.interactiveShellInit`.
 :::{.example}
+
 # Migrating fish functions to `programs.fish.shellFunctions`
 
 Custom fish functions have historically been defined like so:
@@ -681,6 +684,7 @@ The above example can be migrated via the following structured code block:
   };
 }
 ```
+
 :::
 
 - The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
@@ -763,7 +767,7 @@ The above example can be migrated via the following structured code block:
 
 - `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
-- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
+- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)`= false`.
 
 - `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
 
diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
index 7e44cbf664b6..20b0aef49c39 100644
--- a/nixos/modules/services/web-apps/metube.nix
+++ b/nixos/modules/services/web-apps/metube.nix
@@ -28,7 +28,7 @@ in
         description = "Group with will own the downloaded files";
       };
 
-      openPorts = lib.mkOption {
+      openFirewall = lib.mkOption {
         type = lib.types.bool;
         default = false;
         description = "Open the web ui port in the firewall";
@@ -82,7 +82,7 @@ in
       metube = { };
     };
 
-    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openPorts [ (lib.toInt cfg.settings.PORT) ];
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ (lib.toInt cfg.settings.PORT) ];
 
     systemd.services.metube = {
       description = "MeTube";
