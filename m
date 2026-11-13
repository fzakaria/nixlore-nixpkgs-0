From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/doc/rl-2611: link options
Date: Fri, 13 Nov 2026 14:05:30 +0000
Message-ID: <587695.patch.cc7ee41769a2@nixpkgs.nixlore.dev>
In-Reply-To: <587695@nixpkgs.nixlore.dev>
References: <587695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587695/commits/cc7ee41769a2fd9e77593d77099f5b34c6b35a42
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link plain option references to their entries in the options manual
via `#opt-` anchors, and fix a typo in
`programs.fish.interactiveShellInit`.

Not linked:
- removed or renamed options
- module names (e.g. `services.nginx`)
- inline assignments like `option = value`, which need rewording to
  link cleanly

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2611.section.md   | 90 +++++++++----------
 1 file changed, 45 insertions(+), 45 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b79405846542..993751a014c7 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -157,7 +157,7 @@
 
 - [OpenLogi](https://github.com/AprilNEA/OpenLogi), a local-first companion for Logitech HID++ peripherals. Available as [programs.openlogi](#opt-programs.openlogi.enable).
 
-- [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with `nix.buildMachines`.
+- [Lix TOML remote builders](https://docs.lix.systems/manual/lix/stable/advanced-topics/distributed-builds.html#using-a-toml-configuration), remote builder configuration using lix's TOML format. Available as [lix.buildMachines](#opt-lix.buildMachines). Note: incompatible with [`nix.buildMachines`](#opt-nix.buildMachines).
 
 - [Forgejo Runner](https://forgejo.org/docs/latest/admin/actions/), a daemon for Forgejo Actions. Available as [services.forgejo-runner](#opt-services.forgejo-runner.instances).
 
@@ -320,8 +320,8 @@
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
   `artalk` directly. The `services.artalk` module is unaffected.
 
-- `services.opentelemetry-collector.validateConfigFile` now defaults to `true`
-  when the configuration comes from `services.opentelemetry-collector.settings`,
+- [`services.opentelemetry-collector.validateConfigFile`](#opt-services.opentelemetry-collector.validateConfigFile) now defaults to `true`
+  when the configuration comes from [`services.opentelemetry-collector.settings`](#opt-services.opentelemetry-collector.settings),
   so that configuration is validated at build time. It previously defaulted to
   `isStorePath configFile`, which is `false` whenever `settings` is used, so
   the validation never applied to that case.
@@ -330,7 +330,7 @@
   `${env:VAR}` for secrets will now fail to build, because `otelcol validate`
   resolves those references and the files are not available in the build
   sandbox. Set
-  `services.opentelemetry-collector.validateConfigOverrides` to override the
+  [`services.opentelemetry-collector.validateConfigOverrides`](#opt-services.opentelemetry-collector.validateConfigOverrides) to override the
   affected properties for validation only, for example
   `[ "extensions::bearertokenauth::token=stub" ]`, or set
   `services.opentelemetry-collector.validateConfigFile = false` to opt out.
@@ -342,7 +342,7 @@
 
 - Canaille has been updated to 0.4.0. [The release notes mention migration warnings](https://gitlab.com/yaal/canaille/-/blob/0.4.0/CHANGES.rst?ref_type=tags#040---2026-10-28).
 
-- Grafana with declarative plugins (`services.grafana.declarativePlugins`) no longer
+- Grafana with declarative plugins ([`services.grafana.declarativePlugins`](#opt-services.grafana.declarativePlugins)) no longer
   includes default data-sources as these were split out into apps. Make sure to add
   `grafanaPlugins.tempo`, `grafanaPlugins.prometheus`, `grafanaPlugins.jaeger`
   & `grafanaPlugins.loki` as needed.
@@ -379,7 +379,7 @@
     The `firewalld` backend is not affected.
     `virtualisation.podman.dns` has been introduced to allow DNS traffic configuration.
     Network interfaces whose name starts with `podman` are allowed by default.
-    If you have custom podman networks with non-default interface names, add them to `virtualisation.podman.dns.interfaces`.
+    If you have custom podman networks with non-default interface names, add them to [`virtualisation.podman.dns.interfaces`](#opt-virtualisation.podman.dns.interfaces).
 
   - `netavark` is now the only supported networking backend.
   - `slirp4netns` is no longer supported for rootless networking, `pasta` is now the default and only available option.
@@ -396,18 +396,18 @@
   - Upgrading with `nixos-rebuild boot` and rebooting is recommended, to complete the BoltDB migration and drop stale iptables rules.
   - See upstream release notes: https://github.com/podman-container-tools/podman/blob/v6.1.2/RELEASE_NOTES.md#600
 
-- `virtualisation.podman.enable` now sets a default stable path for the init binary used by podman.
+- [`virtualisation.podman.enable`](#opt-virtualisation.podman.enable) now sets a default stable path for the init binary used by podman.
   This prevents containers using `--init` to break between updates.
   Containers started with `--init` must be recreated to pick up the new path.
 
-- `qt.platformTheme` no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
+- [`qt.platformTheme`](#opt-qt.platformTheme) no longer supports the `gtk2` option as GTK 2 had reached end-of-life and will be removed in Nixpkgs.
 
 - `pkgs.php` now points to PHP 8.5
 
 - `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
   - paperless-ngx 3 requires a non-default `PAPERLESS_SECRET_KEY`. The module now generates one automatically, reusing the key from earlier NixOS releases so existing sessions keep working; a key set via `environmentFile` still takes precedence.
   - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
-  - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your `services.paperless.settings` against the migration guide.
+  - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your [`services.paperless.settings`](#opt-services.paperless.settings) against the migration guide.
 
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
@@ -428,7 +428,7 @@
 
 - The `extraArgs` and `check` arguments to `nixos/lib/eval-config.nix` (and therefore to `lib.nixosSystem`) have been removed after being deprecated with a warning since 2021. Passing them is now an evaluation error. Instead of `extraArgs`, set `config._module.args`; instead of `check = false`, set `config._module.check = false`. The `extraArgs` attribute on the resulting configuration has been removed as well.
 
-- Setting the newly added `xdg.directories.enable` to `true` (it is `false` by default) will cause `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables to be set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
+- Setting the newly added [`xdg.directories.enable`](#opt-xdg.directories.enable) to `true` (it is `false` by default) will cause `$XDG_CACHE_HOME`, `$XDG_CONFIG_HOME`, `$XDG_DATA_HOME`, and `$XDG_STATE_HOME` environment variables to be set to the values that should be used as a fallback if the variables are not set, as per [XDG Base Directory specification](https://specifications.freedesktop.org/basedir-spec/latest/).
   Theoretically, this should have no effect on compliant applications, but some applications only comply when they see those variables set, and otherwise just spam into the `$HOME` directory.
   This is wrong, but, hopefully, those applications at least know to *not* ignore their old files/directories in `$HOME` if those already exist.
   Otherwise, some breakage is going to happen.
@@ -443,7 +443,7 @@
 
 - `drasl` 4.0.0 has restructured its configuration options for user registration. See the [release notes](https://github.com/unmojang/drasl/blob/master/doc/release-notes.md#drasl-400) and review your `services.drasl.settings`.
 
-- The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting `services.mullvad-vpn.package` to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable `services.mullvad-vpn.gui.enable`. The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
+- The Mullvad VPN service now has a separate toggle to enable the Mullvad VPN graphical user interface. If you have previously used Mullvad on a desktop by setting [`services.mullvad-vpn.package`](#opt-services.mullvad-vpn.package) to `pkgs.mullvad-vpn`, you should now **unset that option**, and enable [`services.mullvad-vpn.gui.enable`](#opt-services.mullvad-vpn.gui.enable). The VPN will not work if `services.mullvad-vpn.package` is set to `pkgs.mullvad-vpn`, as `pkgs.mullvad-vpn` no longer contains the Mullvad Daemon; please ensure that `services.mullvad-vpn.package` is set to `pkgs.mullvad`, regardless if you plan to enable the graphical user interface or not.
 
 - The [`parsedmarc`](#module-services-parsedmarc) module has switched its default search engine from Elasticsearch to OpenSearch. The `services.parsedmarc.provision.elasticsearch` option has been replaced by [`services.parsedmarc.provision.opensearch`](#opt-services.parsedmarc.provision.opensearch).
 
@@ -459,7 +459,7 @@
 - `gitea` has been updated to major version 28.0.0. The full changelog can be found at <https://blog.gitea.com/release-of-28.0.0/> and the most important breaking changes are:
 
   - The `services.gitea.settings.server.DOMAIN` option has been removed upstream.
-    `services.gitea.settings.server.ROOT_URL` must now be set.
+    [`services.gitea.settings.server.ROOT_URL`](#opt-services.gitea.settings.server.ROOT_URL) must now be set.
 
   - Upstream disabled self-registration by default.
     To allow users to register by themselves, `services.gitea.settings.service.DISABLE_REGISTRATION = false` must be set.
@@ -477,19 +477,19 @@
   Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
 
   If you were relying on `NIX_XDG_DESKTOP_PORTAL_DIR` to point at custom portal
-  definitions, add the package providing them to `xdg.portal.extraPortals`.
+  definitions, add the package providing them to [`xdg.portal.extraPortals`](#opt-xdg.portal.extraPortals).
 
 - Python 2 has been removed from the top-level package set, as it is long past end-of-life. The `python2`, `python27`, `python2Full`, `python27Full`, `python2Packages`, and `python27Packages` attributes, along with the legacy `python`, `pythonFull`, and `pythonPackages` aliases, now throw an error directing you to `python3`. The `isPy2` and `isPy27` package flags have been removed accordingly. The only remaining Python 2 interpreter is vendored inside the `resholve` package for its `oil` dependency and is not exposed for general use.
 
 - `services.bazarr` gained an RFC42-style [`services.bazarr.settings`](#opt-services.bazarr.settings) option backed by `DYNACONF_*` environment variables, with `_secret`-marker support for credentials via systemd's `LoadCredential=`.
-  `services.bazarr.listenPort` is now `services.bazarr.settings.general.port`; existing configurations continue working via `mkRenamedOptionModule`.
+  `services.bazarr.listenPort` is now [`services.bazarr.settings.general.port`](#opt-services.bazarr.settings.general.port); existing configurations continue working via `mkRenamedOptionModule`.
   [`services.bazarr.settings.analytics.enabled`](#opt-services.bazarr.settings.analytics.enabled) defaults to `false` on NixOS to opt users out of upstream's enabled-by-default telemetry.
 
 - The [bazarr](#opt-services.bazarr.enable) systemd service has been security hardened. If you are storing/accessing data in `/home`, you will need to adjust the `ProtectHome` option.
 
-- For security reasons, wrapped programs in `security.wrappers` are now required to be ELF executables.
+- For security reasons, wrapped programs in [`security.wrappers`](#opt-security.wrappers) are now required to be ELF executables.
 
-- `security.polkit.enablePkexecWrapper` has been introduced, making the `pkexec` setuid wrapper opt-in.
+- [`security.polkit.enablePkexecWrapper`](#opt-security.polkit.enablePkexecWrapper) has been introduced, making the `pkexec` setuid wrapper opt-in.
 
 - `services.pghero` has been removed because the `pghero` package was unmaintained and thus dropped from Nixpkgs.
 
@@ -501,17 +501,17 @@
 
 - `virtualisation.containers.registries.block` / `insecure` / `search` were deprecated,
   because they mapped to the deprecated V1 `registries.conf` format.
-  See the new option {option}`virtualisation.containers.registries.settings`
+  See the new option [`virtualisation.containers.registries.settings`](#opt-virtualisation.containers.registries.settings)
   and [containers-registries.conf(5)](https://github.com/containers/image/blob/main/docs/containers-registries.conf.5.md)
   to migrate to the new configuration format.
 
-- When Avahi's mDNS resolver is enabled (`services.avahi.nssmdns4` or `services.avahi.nssmdns6`), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless `services.avahi.nssmdnsFull` is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
+- When Avahi's mDNS resolver is enabled ([`services.avahi.nssmdns4`](#opt-services.avahi.nssmdns4) or [`services.avahi.nssmdns6`](#opt-services.avahi.nssmdns6)), only the minimal mDNS resolver is enabled by default to avoid adding a 5 second delay to every failed reverse hostname lookup (e.g., delaying ping by 5 seconds). The "full" mDNS resolver now remains disabled unless [`services.avahi.nssmdnsFull`](#opt-services.avahi.nssmdnsFull) is also enabled. Users who have customized [`/etc/mdns.allow`](https://github.com/avahi/nss-mdns/tree/master#etcmdnsallow) to allow mDNS domains not ending `.local` must enable `services.avahi.nssmdnsFull` to continue to resolve such domains.
 
-- String values passed to `services.phpfpm.settings`, `services.phpfpm.pools.<name>.phpEnv`, and `services.phpfpm.pools.<name>.settings` are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
+- String values passed to [`services.phpfpm.settings`](#opt-services.phpfpm.settings), [`services.phpfpm.pools.<name>.phpEnv`](#opt-services.phpfpm.pools._name_.phpEnv), and [`services.phpfpm.pools.<name>.settings`](#opt-services.phpfpm.pools._name_.settings) are now properly quoted and escaped, except for the `${}` syntax that is left as-is. If you are manually escaping these values, please adjust accordingly.
 
 - GitLab has been updated from 18.x to 19.x and requires PostgreSQL >= 17, as stated in the [documentation](https://docs.gitlab.com/19.1/install/requirements/#postgresql). Check the [upgrade guide](#module-services-postgres-upgrading) in the NixOS manual on how to upgrade your PostgreSQL installation.
 
-- `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the `services.gitlab.registry.user` option.
+- `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the [`services.gitlab.registry.user`](#opt-services.gitlab.registry.user) option.
 
 - `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog))
 
@@ -521,11 +521,11 @@
 
 - `systemd.user.extraConfig` has been removed in favor of the structured [](#opt-systemd.user.settings.Manager) option. Use `systemd.user.settings.Manager` to set any `systemd-user.conf(5)` option directly. For example, replace `systemd.user.extraConfig = "DefaultTimeoutStartSec=60";` with `systemd.user.settings.Manager.DefaultTimeoutStartSec = 60;`.
 
-- `systemd.nspawn.<name>.settings` has been introduced to replace the individual `execConfig`, `filesConfig` and `networkConfig` options. A rename notice has been added so that existing configurations continue to work.
+- [`systemd.nspawn.<name>.settings`](#opt-systemd.nspawn._name_.settings) has been introduced to replace the individual `execConfig`, `filesConfig` and `networkConfig` options. A rename notice has been added so that existing configurations continue to work.
 
 - `matrix-appservice-discord` was removed from nixpkgs along with its NixOS module (`services.matrix-appservice-discord`) as it is no longer actively maintained upstream. Use the actively-maintained puppeting bridge [`mautrix-discord`](#opt-services.mautrix-discord.enable) instead.
 
-- `services.logrotate.configFile` has been removed. If you still need to load a config from another directory, use `include` directives within `services.logrotate.settings`.
+- `services.logrotate.configFile` has been removed. If you still need to load a config from another directory, use `include` directives within [`services.logrotate.settings`](#opt-services.logrotate.settings).
 
 - Home Assistant 2026.8.0 migrated its HTTP configuration from YAML into the frontend. After upgrading, any options configured under `services.home-assistant.config.http` can be removed. HTTP settings can now be configured from the Home Assistant frontend under [Settings → System → Network](https://my.home-assistant.io/redirect/network). If no HTTP settings were previously configured, Home Assistant will default to listening on all interfaces on port 8123.
 
@@ -538,13 +538,13 @@
 
 - The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
-- `services.plantuml-server.packages.jetty` now supports `jetty_12`, it no longer supports `jetty_11`.
+- [`services.plantuml-server.packages.jetty`](#opt-services.plantuml-server.packages.jetty) now supports `jetty_12`, it no longer supports `jetty_11`.
 
 - `services.mtprotoproxy.extraConfig`, `services.mtprotoproxy.adTag`, `services.mtprotoproxy.users` and `services.mtprotoproxy.port` have been removed in favor of [`services.mtprotoproxy.settings`](#opt-services.mtprotoproxy.settings).
 
 - `services.sickbeard` has been removed because all remaining compatible forks were removed from Nixpkgs due to security concerns. See [#560697](https://github.com/NixOS/nixpkgs/issues/560697) for details.
 
-- `services.nginx` has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`. Make sure to remove `worker_processes` from your own config (e.g. `services.nginx.appendConfig`) as nginx doesn't allow more than one definition.
+- `services.nginx` has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`. Make sure to remove `worker_processes` from your own config (e.g. [`services.nginx.appendConfig`](#opt-services.nginx.appendConfig)) as nginx doesn't allow more than one definition.
 
 - `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
@@ -552,7 +552,7 @@
 
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options. See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
-- `services.multipath.enable` no longer has any stage 1 implementation due to the removal of scripted stage 1.
+- [`services.multipath.enable`](#opt-services.multipath.enable) no longer has any stage 1 implementation due to the removal of scripted stage 1.
 
 - `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2. `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
 
@@ -562,9 +562,9 @@
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
-- The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through `services.papra.environment` to enable sandbox passthrough.
+- The papra NixOS module is now hardening the systemd unit by default. If this breaks any of the configured directories, please reconfigure them through [`services.papra.environment`](#opt-services.papra.environment) to enable sandbox passthrough.
 
-- The `image/repart.nix` module now requires users to explicitly enable its use via `image.repart.enable`.
+- The `image/repart.nix` module now requires users to explicitly enable its use via [`image.repart.enable`](#opt-image.repart.enable).
 
 - `dhcpcd` has been updated to 10.5, which hardens its control socket ([CVE-2026-56117](https://nvd.nist.gov/vuln/detail/CVE-2026-56117)). The world-accessible `/run/dhcpcd/unpriv.sock` is gone and `/run/dhcpcd/sock` is only accessible to the `dhcpcd` user, so unprivileged users can no longer query dhcpcd (e.g. `dhcpcd -U`, `dhcpcd --dumplease`). To grant a group read access, set [](#opt-networking.dhcpcd.readGroup). [](#opt-programs.captive-browser.enable) sets it to `dhcpcd-read` when [](#opt-programs.captive-browser.dhcp-dns) is the default dhcpcd command, so add the users who run `captive-browser` to that group. `readGroup` only grants read access. Control commands, such as renewing or releasing a lease, still need root or a `controlgroup` (see `dhcpcd.conf(5)`).
 
@@ -598,7 +598,7 @@
 - `hydra` has been updated to the Rust queue runner/evaluator:
   - `services.hydra.dbi` was replaced by [services.hydra.dbUrl](#opt-services.hydra.dbUrl), which takes a `postgres://` URL instead of a DBI string.
   - `services.hydra.buildMachinesFiles` was removed. The queue runner no longer connects to build machines over SSH. Instead each build machine (including the Hydra host itself, if it should build) must enable [services.hydra-builder](#opt-services.hydra-builder.enable) and point it at [services.hydra.queueRunner.grpc](#opt-services.hydra.queueRunner.grpc.port).
-  - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via `services.hydra.queueRunner.settings`, [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and `services.hydra.ws.settings` respectively, instead of `hydra.conf`.
+  - The queue runner, evaluator and the new `hydra-ws` log streaming service are configured via [`services.hydra.queueRunner.settings`](#opt-services.hydra.queueRunner.settings), [services.hydra.evaluatorSettings](#opt-services.hydra.evaluatorSettings) and [`services.hydra.ws.settings`](#opt-services.hydra.ws.settings) respectively, instead of `hydra.conf`.
   - The experimental `hydra-ad-hoc` service, which presents Hydra as a Nix daemon so that clients can submit builds directly, can be enabled with [services.hydra.adHoc.enable](#opt-services.hydra.adHoc.enable).
   - The queue runner, the builder and `hydra-ad-hoc` can export OpenTelemetry traces, see [services.hydra.queueRunner.otel.enable](#opt-services.hydra.queueRunner.otel.enable), [services.hydra-builder.otel.enable](#opt-services.hydra-builder.otel.enable) and [services.hydra.adHoc.otel.enable](#opt-services.hydra.adHoc.otel.enable).
   - [services.hydra.tracker](#opt-services.hydra.tracker) is now written to `hydra.conf`. It previously had no effect, since Hydra stopped reading `HYDRA_TRACKER` in 2022.
@@ -608,12 +608,12 @@
 - Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages has been updated to `v2.0.0`.
   - The suite packages have been renamed: `dms-shell` to `dux-shell`, `dms-greeter` to `dux-greeter`, `dankcalendar` to `dux-calendar`, `dsearch` to `dux-search`, and `dgop` to `dux-gop`.
   - The NixOS options `programs.dms-shell`, `services.displayManager.dms-greeter`, and `programs.dsearch` have been renamed to `programs.dux-shell`, `services.displayManager.dux-greeter`, and `programs.dux-search`. The old package and option names remain available as deprecated aliases.
-  - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default Dux Shell environment and can be excluded with `programs.dux-shell.excludePackages`. Networking and calendar backends are now configured separately.
-  - `programs.dux-shell.enable` no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
+  - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default Dux Shell environment and can be excluded with [`programs.dux-shell.excludePackages`](#opt-programs.dux-shell.excludePackages). Networking and calendar backends are now configured separately.
+  - [`programs.dux-shell.enable`](#opt-programs.dux-shell.enable) no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
 
 - `services.porn-vault.settings.persistence.libraryPath` needs to be appended with "/library" for existing users using a non-default value for that option, due to upstream changes.
 
-- `services.porn-vault.settings` may need changes when using non-default options, due to upstream changes. Chack the new default module config for reference.
+- [`services.porn-vault.settings`](#opt-services.porn-vault.settings) may need changes when using non-default options, due to upstream changes. Chack the new default module config for reference.
 
 - Flarum 2 is now available as `pkgs.flarum_2`. Flarum 1 has moved to `pkgs.flarum_1`, and `pkgs.flarum` is now a deprecated alias for it. [`services.flarum.package`](#opt-services.flarum.package) now defaults to:
   - `pkgs.flarum_1` if [`system.stateVersion`](#opt-system.stateVersion) is older than 26.11, so existing installations keep running Flarum 1;
@@ -651,9 +651,9 @@
 
 - `services.keycloak` can now connect to MySQL and MariaDB over a Unix socket, like PostgreSQL, by setting [](#opt-services.keycloak.database.host) to the socket file. The `junixsocket` plugins are now added automatically whenever `host` is a socket path, so manually added ones can be removed from [](#opt-services.keycloak.plugins).
 
-- `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with `services.harmonia.gc.automatic` as an alternative to `nix.gc.automatic`.
+- `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with [`services.harmonia.gc.automatic`](#opt-services.harmonia.gc.automatic) as an alternative to [`nix.gc.automatic`](#opt-nix.gc.automatic).
 
-- `services.nar-serve.domain` now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
+- [`services.nar-serve.domain`](#opt-services.nar-serve.domain) now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
 
 - `services.pgbackrest` now keeps its lock files in {file}`/run/pgbackrest` instead of {file}`/tmp`, so that pgbackrest and the postgres user share access to them.
 
@@ -666,13 +666,13 @@
 
 - The `tdarr-server`, `tdarr-node` and `tdarrPackages` package attributes have been replaced by `tdarr.server` and `tdarr.node`. The old names still work as deprecated aliases.
 
-- The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, `virtualisation.xen.store.package`.
+- The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, [`virtualisation.xen.store.package`](#opt-virtualisation.xen.store.package).
 
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - NixOS tests using `systemd-nspawn` containers now support graphical X11 applications, including keyboard input, screenshots, and OCR. The [interactive test driver](#sec-nixos-test-interactive-graphical) opens each container's default X11 display in TigerVNC for observation and input.
 
-- The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`program.fish.interactiveShellInit`.
+- The [`programs.fish.shellFunctions`](#opt-programs.fish.shellFunctions) option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with [`programs.fish.interactiveShellInit`](#opt-programs.fish.interactiveShellInit).
 :::{.example}
 # Migrating fish functions to `programs.fish.shellFunctions`
 
@@ -707,7 +707,7 @@ The above example can be migrated via the following structured code block:
 ```
 :::
 
-- The new {option}`programs.ssh.hosts` option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via {option}`programs.ssh.extraConfig`. Each block declares an {option}`programs.ssh.hosts.<name>.order`, since `ssh_config` applies the first obtained value for each keyword.
+- The new [`programs.ssh.hosts`](#opt-programs.ssh.hosts) option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via [`programs.ssh.extraConfig`](#opt-programs.ssh.extraConfig). Each block declares an [`programs.ssh.hosts.<name>.order`](#opt-programs.ssh.hosts._name_.order), since `ssh_config` applies the first obtained value for each keyword.
 
 - `services.openssh` now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
 
@@ -737,13 +737,13 @@ The above example can be migrated via the following structured code block:
 
 - The [monero](#opt-services.monero.enable) systemd service has been security hardened.
 
-- `security.run0.enableSudoAlias` now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
+- [`security.run0.enableSudoAlias`](#opt-security.run0.enableSudoAlias) now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
 - With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
-- `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via `security.polkit.settings.Polkitd.ExpirationSeconds`.
+- `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via [`security.polkit.settings.Polkitd.ExpirationSeconds`](#opt-security.polkit.settings.Polkitd.ExpirationSeconds).
 
-- `services.phpfpm.pools.<name>.phpOptions`, `services.phpfpm.phpOptions` and `services.httpd.phpOptions` are now attribute sets instead of strings.
+- [`services.phpfpm.pools.<name>.phpOptions`](#opt-services.phpfpm.pools._name_.phpOptions), [`services.phpfpm.phpOptions`](#opt-services.phpfpm.phpOptions) and [`services.httpd.phpOptions`](#opt-services.httpd.phpOptions) are now attribute sets instead of strings.
   Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. `services.phpfpm.pools.<name>.phpOptions = { "date.timezone" = "CET"; };`.
 
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
@@ -754,14 +754,14 @@ The above example can be migrated via the following structured code block:
 
 - PHP 8.2 (`pkgs.php82`) has been removed since it has reached its end of life.
 
-- `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set `services.nginx.package` to `pkgs.openresty` instead — the option configures the Lua search path for it too.
+- `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set [`services.nginx.package`](#opt-services.nginx.package) to `pkgs.openresty` instead — the option configures the Lua search path for it too.
 
-- `services.nginx.virtualHosts.<name>.locations.<name>` gained a new `useGrpcErrorPages` option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
+- `services.nginx.virtualHosts.<name>.locations.<name>` gained a new [`useGrpcErrorPages`](#opt-services.nginx.virtualHosts._name_.locations._name_.useGrpcErrorPages) option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
 
-- `security.polkit.settings` added for RFC42 style configuration of the polkitd daemon.
+- [`security.polkit.settings`](#opt-security.polkit.settings) added for RFC42 style configuration of the polkitd daemon.
 
 - `security.polkit` now opens the `polkit-agent-helper@` sandbox for U2F and Yubico devices when `security.pam.services.polkit-1.u2f.enable` or `security.pam.services.polkit-1.yubicoAuth` is set.
-  It previously followed the global `security.pam.u2f.enable` and `security.pam.yubico.enable`.
+  It previously followed the global [`security.pam.u2f.enable`](#opt-security.pam.u2f.enable) and [`security.pam.yubico.enable`](#opt-security.pam.yubico.enable).
   The per-service options default to the global ones, so only configurations that disable them for `polkit-1` see a change.
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
@@ -795,7 +795,7 @@ The above example can be migrated via the following structured code block:
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
 
-- Added `virtualisation.oci-containers.containers.<name>.tmpFs` to configure `tmpfs` mounts on OCI containers. Refer to the [Docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/) for the full list of mount options.
+- Added [`virtualisation.oci-containers.containers.<name>.tmpFs`](#opt-virtualisation.oci-containers.containers._name_.tmpFs) to configure `tmpfs` mounts on OCI containers. Refer to the [Docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/) for the full list of mount options.
 
 - The `authelia` module now uses systemd's `LoadCredential` to load all files defined in `secrets`. As such, these files no longer need to be readable by the authelia user and group: they can for example be set to be only readable by the root user.
 
@@ -805,7 +805,7 @@ The above example can be migrated via the following structured code block:
 
 - The latest available version of Nextcloud is v34 (available as `pkgs.nextcloud34`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
-  - If `system.stateVersion` is >=26.11, `pkgs.nextcloud34` will be installed by default.
+  - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.11, `pkgs.nextcloud34` will be installed by default.
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.05, `pkgs.nextcloud33` will be installed by default.
   - `nextcloud32` is EOL and was thus removed.
   - Please note that an upgrade from v32 (or older) to v34 directly is not possible. Please upgrade to `nextcloud33` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring `services.nextcloud.package = pkgs.nextcloud33;`.
