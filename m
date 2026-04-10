From: "Hunter Wilkins" <hunter.wilkins2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/metube: use systemd.tmpfiles.settings instead of rules
Date: Fri, 10 Apr 2026 22:39:46 +0000
Message-ID: <508774.patch.129831cd2f09@nixpkgs.nixlore.dev>
In-Reply-To: <508774@nixpkgs.nixlore.dev>
References: <508774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508774/commits/129831cd2f09900b27f02ef4df2d70b548374c18
X-GitHub-Login: hunterwilkins2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md    | 17 ++++++++---------
 .../manual/release-notes/rl-2611.section.md    | 18 ++++++++----------
 nixos/modules/services/web-apps/metube.nix     |  8 +++++---
 3 files changed, 21 insertions(+), 22 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index bdcff411e46c..481befe59433 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -20,7 +20,6 @@
 - The system.nix file has been added as an alternative entry point to configuration.nix (and flake.nix) that allows configuring NixOS without using `nix-channel`.
   This file must evaluate to a NixOS system derivation or an attribute set of such derivations, in which case the attribute to build has to be selected with the `--attr` option of `nixos-rebuild` or `nixos-install`.
   For example,
-
   ```nix
   # system.nix
   let
@@ -123,7 +122,7 @@
 
 - [pyroscope](https://github.com/grafana/pyroscope), a continuous profiling platform that allows for performance debugging. Available as [services.pyroscope](#opt-services.pyroscope.enable).
 
-- [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as [services.displayManager.dms-greeter](#opt-services.displayManager.dms-greeter.enable).
+- [dms-greeter](https://danklinux.com), a modern display manager greeter for DankMaterialShell that works with greetd and supports multiple Wayland compositors. Available as `services.displayManager.dms-greeter`.
 
 - [dsearch](https://github.com/AvengeMedia/danksearch), a fast filesystem search service with fuzzy matching. Available as `programs.dsearch`.
 
@@ -213,11 +212,11 @@
 - `opentrack`, `slushload`, `synthesia`, `vtfedit`, `winbox`, `wineasio`, and `yabridge` use wineWow64Packages instead of wineWowPackages as wine versions >= 11.0 have deprecated wineWowPackages. As such, the prefixes for these packages are NOT backwards compatible and need to be regenerated with potential for data loss.
 
 - []{#sec-release-26.05-incompatibilities-profiles-hardened-removed} `profiles/hardened` has been removed, because:
-  - It lacks a consistent and transparent baseline or standard,
-  - It may introduce unexpected breakage or degrade performance without clear benefit,
-  - It is difficult to manage user expectations, especially since the implications of enabling it are not always obvious,
-  - and as multiple contributors have noted, it is often more of a “grab bag” of settings than a cohesive security policy.
-  - See [NixOS Hardening](https://wiki.nixos.org/wiki/NixOS_Hardening) wiki page for hardening options.
+   - It lacks a consistent and transparent baseline or standard,
+   - It may introduce unexpected breakage or degrade performance without clear benefit,
+   - It is difficult to manage user expectations, especially since the implications of enabling it are not always obvious,
+   - and as multiple contributors have noted, it is often more of a “grab bag” of settings than a cohesive security policy.
+   - See [NixOS Hardening](https://wiki.nixos.org/wiki/NixOS_Hardening) wiki page for hardening options.
 
 - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
 
@@ -444,10 +443,10 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 - `security.acme` now defaults to a dynamic renewal duration, if
   [security.acme.defaults.validMinDays](#opt-security.acme.defaults.validMinDays)
   remains unset. This accommodates certificates with different ACME profile:
-  - For certificates with a total validity at or above 10 days renewal will happen
+    - For certificates with a total validity at or above 10 days renewal will happen
       after two thirds of the lifetime has passed (e.g. a certificate valid for 90
       days renews once the validity falls below 30 days)
-  - For shortlived certificates with a total validity below 10 days renewal
+    - For shortlived certificates with a total validity below 10 days renewal
       will happen after half of the total lifetime has passed
 
 - The module for the Dovecot IMAP server, [services.dovecot2](#opt-services.dovecot2.enable), now uses RFC-42-style settings, exposing a structured interface to write the configuration file.
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index dd56a9b85bbf..7a7084e18b0d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -11,7 +11,7 @@
   instead.
 
   This affects for example users who pull Nixpkgs as a flake input from
-  <https://channels.nixos.org>:
+  https://channels.nixos.org:
 
   ```diff
   -nixpkgs.url = "https://channels.nixos.org/nixos-26.05/nixexprs.tar.xz";
@@ -95,8 +95,6 @@
 
 - [Yopass](https://yopass.se/), a secure way to share secrets, passwords and files. Available as [services.yopass](#opt-services.yopass.enable).
 
-- [metube](https://github.com/alexta69/metube), a self-hosted video downloader for YouTube and other sites. Available as [services.metube](#opt-services.metube.enable).
-
 - [Moonlight Qt](https://moonlight-stream.org/), a client for playing your PC games on almost any device. Available as [programs.moonlight-qt](#opt-programs.moonlight-qt.enable).
 
 - [udp514-journal](https://github.com/eworm-de/udp514-journal), a service to forward remote syslog messages to systemd-journal. Available as [services.udp514-journal](#opt-services.udp514-journal.enable).
@@ -121,6 +119,8 @@
 
 - [OnlyOffice](https://www.onlyoffice.com), a free and open-source office suite. Available as [programs.onlyoffice](#opt-programs.onlyoffice.enable).
 
+- [metube](https://github.com/alexta69/metube), a self-hosted video downloader for YouTube and other sites. Available as [services.metube](#opt-services.metube.enable).
+
 - [mail-tlsa-check-exporter](https://github.com/ietf-tools/mail-tlsa-check-exporter), validates SMTP / IMAP server certificates against a TLSA record as a Prometheus exporter. Available as [services.prometheus.exporters.mail-tlsa-check](#opt-services.prometheus.exporters.mail-tlsa-check.enable).
 
 - [snowflake-prometheus-exporter](https://github.com/grafana/snowflake-prometheus-exporter), a Prometheus exporter for Snowflake metrics. Available as [services.prometheus.exporters.snowflake](#opt-services.prometheus.exporters.snowflake.enable).
@@ -346,8 +346,8 @@
   In particular, `lego renew` has been replaced by the renewal mode of `lego run`.
   The certificate identifiers formed by `domain` and `extraDomainNames` must be unique and canonical to avoid repeated renewals. Use IDNA A-labels for internationalized domain names and RFC 5952 notation for IPv6 addresses.
   The `security.acme.*.dnsPropagationCheck` option has been split into two options:
-  - `security.acme.*.dnsAuthoritativePropagationCheck` checks propagation by querying the zone's authoritative nameservers directly.
-  - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
+    - `security.acme.*.dnsAuthoritativePropagationCheck` checks propagation by querying the zone's authoritative nameservers directly.
+    - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
   Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
 
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
@@ -372,7 +372,7 @@
     Existing containers using `slirp4netns` must be migrated using `podman system migrate`.
   - Configuration was rewritten and now follows the [UAPI.6 Configuration Files Specification](https://uapi-group.org/specifications/specs/configuration_files_specification/).
 
-    See <https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md>.
+    See https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md.
 
     Configuration files are now split into common, rootful and rootless versions.
     `virtualisation.containers` was updated to support the new configuration format.
@@ -380,7 +380,7 @@
     Configurations which set `graphroot` or `runroot` must move these from the common configuration to the rootful config
     because rootless podman reads this configuration now as well.
   - Upgrading with `nixos-rebuild boot` and rebooting is recommended, to complete the BoltDB migration and drop stale iptables rules.
-  - See upstream release notes: <https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600>
+  - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
 
 - `virtualisation.podman.enable` now sets a default stable path for the init binary used by podman.
   This prevents containers using `--init` to break between updates.
@@ -652,7 +652,6 @@
 
 - The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`program.fish.interactiveShellInit`.
 :::{.example}
-
 # Migrating fish functions to `programs.fish.shellFunctions`
 
 Custom fish functions have historically been defined like so:
@@ -684,7 +683,6 @@ The above example can be migrated via the following structured code block:
   };
 }
 ```
-
 :::
 
 - The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
@@ -767,7 +765,7 @@ The above example can be migrated via the following structured code block:
 
 - `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
-- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)`= false`.
+- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
 - `services.xserver.desktopManager.phosh` has been renamed to [`services.desktopManager.phosh`](#opt-services.desktopManager.phosh.enable). The old option path continues to work via a compatibility alias.
 
diff --git a/nixos/modules/services/web-apps/metube.nix b/nixos/modules/services/web-apps/metube.nix
index 20b0aef49c39..efb0ae12f9d3 100644
--- a/nixos/modules/services/web-apps/metube.nix
+++ b/nixos/modules/services/web-apps/metube.nix
@@ -67,9 +67,11 @@ in
       TEMP_DIR = "/tmp";
     };
 
-    systemd.tmpfiles.rules = [
-      "d ${cfg.settings.DOWNLOAD_DIR} 0755 ${cfg.user} ${cfg.group} - -"
-    ];
+    systemd.tmpfiles.settings."10-metube".${cfg.settings.DOWNLOAD_DIR}.d = {
+      mode = "0755";
+      user = cfg.user;
+      group = cfg.group;
+    };
 
     users.users = lib.optionalAttrs (cfg.user == "metube") {
       metube = {
