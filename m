From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/doc/rl-2611: link module names to their enable option
Date: Fri, 13 Nov 2026 14:05:32 +0000
Message-ID: <587695.patch.9fe32f96b34b@nixpkgs.nixlore.dev>
In-Reply-To: <587695@nixpkgs.nixlore.dev>
References: <587695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587695/commits/9fe32f96b34befce27942039fff1efaf69ec08da
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules have no anchor of their own in the options manual, so link
mentions like `services.nginx` to their `.enable` option, as most
existing release notes do.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2611.section.md   | 70 +++++++++----------
 1 file changed, 35 insertions(+), 35 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index d34734346967..b58fd0654538 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -286,7 +286,7 @@
 - `immich-public-proxy` has been updated to 4.x, which requires Immich 3.0.0 or newer and no longer reads some old config keys.
   Check [`services.immich-public-proxy.settings`](#opt-services.immich-public-proxy.settings) against the [upstream upgrade notes](https://docs.ipp.nz/upgrading#upgrading-to-4-0).
 
-- `services.music-assistant` no longer ships the service API credentials that upstream bundles
+- [`services.music-assistant`](#opt-services.music-assistant.enable) no longer ships the service API credentials that upstream bundles
   only in its official release builds. Providers that rely on them (`spotify`, `qobuz`,
   `apple_music`, `theaudiodb`, `fanarttv`) no longer work out of the box. Register your own
   credentials and pass them through `MASS_APP_VAR_*` environment variables or a
@@ -318,7 +318,7 @@
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
-  `artalk` directly. The `services.artalk` module is unaffected.
+  `artalk` directly. The [`services.artalk`](#opt-services.artalk.enable) module is unaffected.
 
 - [`services.opentelemetry-collector.validateConfigFile`](#opt-services.opentelemetry-collector.validateConfigFile) now defaults to `true`
   when the configuration comes from [`services.opentelemetry-collector.settings`](#opt-services.opentelemetry-collector.settings),
@@ -389,7 +389,7 @@
     See https://github.com/podman-container-tools/podman/blob/v6.0.0/contrib/design-docs/config-file-parsing.md.
 
     Configuration files are now split into common, rootful and rootless versions.
-    `virtualisation.containers` was updated to support the new configuration format.
+    [`virtualisation.containers`](#opt-virtualisation.containers.enable) was updated to support the new configuration format.
 
     Configurations which set `graphroot` or `runroot` must move these from the common configuration to the rootful config
     because rootless podman reads this configuration now as well.
@@ -404,19 +404,19 @@
 
 - `pkgs.php` now points to PHP 8.5
 
-- `services.paperless` has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
+- [`services.paperless`](#opt-services.paperless.enable) has been updated to paperless-ngx 3.0, a major release; review the [upstream v3 migration guide](https://docs.paperless-ngx.com/migration-v3/) before upgrading.
   - paperless-ngx 3 requires a non-default `PAPERLESS_SECRET_KEY`. The module now generates one automatically, reusing the key from earlier NixOS releases so existing sessions keep working; a key set via `environmentFile` still takes precedence.
   - The full-text search backend changed from Whoosh to Tantivy. The search index is rebuilt automatically on the first start after upgrading, which can take a while for large document sets.
   - Some settings changed or were removed (for example, an external database now needs an explicit `PAPERLESS_DBENGINE`); review your [`services.paperless.settings`](#opt-services.paperless.settings) against the migration guide.
 
-- `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
+- [`services.alps`](#opt-services.alps.enable) has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Nginx no longer includes the unmaintained dav module per default.
   If you happened to use it via a `dav_*` directive, you can include it again by adding `pkgs.nginxModules.dav` to [`services.nginx.additionalModules`](#opt-services.nginx.additionalModules).
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
-- `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
+- [`services.pid-fan-controller`](#opt-services.pid-fan-controller.enable) no longer provides deep configuration rewriting and adheres now fully to RFC42.
 
 - `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
 
@@ -450,7 +450,7 @@
 - TUI command of `tracexec` now allocates a pseudo terminal by default. Use `--no-tty` to run without one and redirect the tracee's stdin, stdout, and
   stderr to `/dev/null`. eBPF system-wide tracing continues to run without a pseudo terminal automatically. The old `-t/--tty` parameter is removed.
 
-- A number of options for `services.llama-cpp` have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
+- A number of options for [`services.llama-cpp`](#opt-services.llama-cpp.enable) have been removed in favor of the structured [](#opt-services.llama-cpp.settings) option, attributes from which are used as arguments to `llama-server` executable, you can see all available options by running `llama-server --help`. Configuring model presets using Nix attribute set via `services.llama-cpp.modelsPreset` is no longer supported, please use `services.llama-cpp.settings.models-preset` with a path to an INI file containing desired options.
 
 - `crowdsec` module has been rewritten. Some attributes have been moved and/or removed for better maintainability including bug fixes during startup.
 
@@ -471,9 +471,9 @@
 
 - `ensure-printers.service` has been replaced with an `ExecStartPost` hook in `cups.service`. If you have made any manual modifications to this unit, you should move the modifications to `cups.service` instead.
 
-- `services.adguardhome` no longer supports `settings.schema_version` values below 23.
+- [`services.adguardhome`](#opt-services.adguardhome.enable) no longer supports `settings.schema_version` values below 23.
 
-- The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in `xdg.portal` module.
+- The `NIX_XDG_DESKTOP_PORTAL_DIR` environment variable is no longer used in the `xdg-desktop-portal` package and is therefore no longer set in [`xdg.portal`](#opt-xdg.portal.enable) module.
   Instead the `XDG_DATA_DIRS` environment variable is used to find xdg-portals.
 
   If you were relying on `NIX_XDG_DESKTOP_PORTAL_DIR` to point at custom portal
@@ -481,7 +481,7 @@
 
 - Python 2 has been removed from the top-level package set, as it is long past end-of-life. The `python2`, `python27`, `python2Full`, `python27Full`, `python2Packages`, and `python27Packages` attributes, along with the legacy `python`, `pythonFull`, and `pythonPackages` aliases, now throw an error directing you to `python3`. The `isPy2` and `isPy27` package flags have been removed accordingly. The only remaining Python 2 interpreter is vendored inside the `resholve` package for its `oil` dependency and is not exposed for general use.
 
-- `services.bazarr` gained an RFC42-style [`services.bazarr.settings`](#opt-services.bazarr.settings) option backed by `DYNACONF_*` environment variables, with `_secret`-marker support for credentials via systemd's `LoadCredential=`.
+- [`services.bazarr`](#opt-services.bazarr.enable) gained an RFC42-style [`services.bazarr.settings`](#opt-services.bazarr.settings) option backed by `DYNACONF_*` environment variables, with `_secret`-marker support for credentials via systemd's `LoadCredential=`.
   `services.bazarr.listenPort` is now [`services.bazarr.settings.general.port`](#opt-services.bazarr.settings.general.port); existing configurations continue working via `mkRenamedOptionModule`.
   [`services.bazarr.settings.analytics.enabled`](#opt-services.bazarr.settings.analytics.enabled) defaults to `false` on NixOS to opt users out of upstream's enabled-by-default telemetry.
 
@@ -511,7 +511,7 @@
 
 - GitLab has been updated from 18.x to 19.x and requires PostgreSQL >= 17, as stated in the [documentation](https://docs.gitlab.com/19.1/install/requirements/#postgresql). Check the [upgrade guide](#module-services-postgres-upgrading) in the NixOS manual on how to upgrade your PostgreSQL installation.
 
-- `services.gitlab.registry` has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the [`services.gitlab.registry.user`](#opt-services.gitlab.registry.user) option.
+- [`services.gitlab.registry`](#opt-services.gitlab.registry.enable) has been modified so that the GitLab container registry runs in the `gitlab-container-registry` system user. This behavior can be modified with the [`services.gitlab.registry.user`](#opt-services.gitlab.registry.user) option.
 
 - `fail2ban` has been updated to 1.1.1, which has a few breaking changes compared to 1.1.0 ([changelog](https://github.com/fail2ban/fail2ban/blob/1.1.1/ChangeLog))
 
@@ -536,7 +536,7 @@
 - `security.unprivilegedUsernsClone` has been removed. The option controls a sysctl only provided by the removed -hardened kernels. The removal should only affect users running custom hardened kernels.
   Disabling user-namespace is possible by setting `boot.kernel.sysctl."user.max_user_namespaces"` to zero, but not generally advised, as browsers, like firefox and chrome, and many other user tools use namespaces for sandboxing.
 
-- The `services.syncthing` module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
+- The [`services.syncthing`](#opt-services.syncthing.enable) module now updates the Syncthing REST API using partial updates (`PATCH`) instead of full replacements (`PUT`) for general settings. Updating these settings was broken and prone to errors after updates, see [#428808](https://github.com/NixOS/nixpkgs/issues/428808) and [#528889](https://github.com/NixOS/nixpkgs/issues/528889). As a result, settings modified manually through the Syncthing Web UI that are not explicitly defined in your Nix configuration will now persist across rebuilds.
 
 - [`services.plantuml-server.packages.jetty`](#opt-services.plantuml-server.packages.jetty) now supports `jetty_12`, it no longer supports `jetty_11`.
 
@@ -544,17 +544,17 @@
 
 - `services.sickbeard` has been removed because all remaining compatible forks were removed from Nixpkgs due to security concerns. See [#560697](https://github.com/NixOS/nixpkgs/issues/560697) for details.
 
-- `services.nginx` has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`. Make sure to remove `worker_processes` from your own config (e.g. [`services.nginx.appendConfig`](#opt-services.nginx.appendConfig)) as nginx doesn't allow more than one definition.
+- [`services.nginx`](#opt-services.nginx.enable) has a new option to set the number of worker processes to launch. It's set by default to `auto` instead of the previous default `1`. Make sure to remove `worker_processes` from your own config (e.g. [`services.nginx.appendConfig`](#opt-services.nginx.appendConfig)) as nginx doesn't allow more than one definition.
 
-- `services.komodo-periphery` has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
+- [`services.komodo-periphery`](#opt-services.komodo-periphery.enable) has been updated to support version 2.0.0. Some options have been renamed to match the new configuration structure; compatibility aliases are provided for the renamed options. The `passkeys` and `outbound.onboardingKey` options have been removed; use `passkeyFiles`, `auth.privateKey`/`auth.corePublicKeys`, or `outbound.onboardingKeyFile` instead. New outbound mode configuration is available under `outbound.*`.
 
-- `services.pdfding` has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
+- [`services.pdfding`](#opt-services.pdfding.enable) has been updated to support pdfding version 1.14.0. The automated backup functionality `services.pdfding.backup` option has been removed.
 
 - `sing-box` has been updated to 1.14.0, which has removed some deprecated options. See [upstream documentation](https://sing-box.sagernet.org/migration/) for details and migration options.
 
 - [`services.multipath.enable`](#opt-services.multipath.enable) no longer has any stage 1 implementation due to the removal of scripted stage 1.
 
-- `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2. `services.postsrsd` is the recommended replacement for Sender Rewriting Scheme support with Postfix.
+- `services.pfix-srsd` and the supporting `pfixtools` package have been removed, as the project is dormant and does not support pcre2. [`services.postsrsd`](#opt-services.postsrsd.enable) is the recommended replacement for Sender Rewriting Scheme support with Postfix.
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
@@ -607,9 +607,9 @@
 
 - Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages has been updated to `v2.0.0`.
   - The suite packages have been renamed: `dms-shell` to `dux-shell`, `dms-greeter` to `dux-greeter`, `dankcalendar` to `dux-calendar`, `dsearch` to `dux-search`, and `dgop` to `dux-gop`.
-  - The NixOS options `programs.dms-shell`, `services.displayManager.dms-greeter`, and `programs.dsearch` have been renamed to `programs.dux-shell`, `services.displayManager.dux-greeter`, and `programs.dux-search`. The old package and option names remain available as deprecated aliases.
+  - The NixOS options `programs.dms-shell`, `services.displayManager.dms-greeter`, and `programs.dsearch` have been renamed to [`programs.dux-shell`](#opt-programs.dux-shell.enable), [`services.displayManager.dux-greeter`](#opt-services.displayManager.dux-greeter.enable), and [`programs.dux-search`](#opt-programs.dux-search.enable). The old package and option names remain available as deprecated aliases.
   - The `programs.dux-shell.enableVPN`, `enableDynamicTheming`, `enableAudioWavelength`, and `enableCalendarEvents` options have been removed. `matugen` and `cava` are now included in the default Dux Shell environment and can be excluded with [`programs.dux-shell.excludePackages`](#opt-programs.dux-shell.excludePackages). Networking and calendar backends are now configured separately.
-  - [`programs.dux-shell.enable`](#opt-programs.dux-shell.enable) no longer enables `services.power-profiles-daemon` by default. Configure a power profile provider separately.
+  - [`programs.dux-shell.enable`](#opt-programs.dux-shell.enable) no longer enables [`services.power-profiles-daemon`](#opt-services.power-profiles-daemon.enable) by default. Configure a power profile provider separately.
 
 - `services.porn-vault.settings.persistence.libraryPath` needs to be appended with "/library" for existing users using a non-default value for that option, due to upstream changes.
 
@@ -631,7 +631,7 @@
 
 - [services.immich-public-proxy](#opt-services.immich-public-proxy.enable) can now run the optional upload service, which lets visitors of a shared link send photos and videos into it, with [services.immich-public-proxy.upload.enable](#opt-services.immich-public-proxy.upload.enable).
 
-- `services.k3s` and `services.rke2` now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
+- [`services.k3s`](#opt-services.k3s.enable) and [`services.rke2`](#opt-services.rke2.enable) now expose the images declared in `images` through a `/nix/store` directory symlinked into `/var/lib/rancher/${name}/agent/images/nixos/`. The directory's store path changes whenever any image derivation changes, which makes k3s/rke2 detect and re-import the new archives, while `/var/lib/rancher/${name}/agent/images/` itself remains a normal directory that can still be used for manually added images. Previously, each image was linked with a fixed file name directly in that directory, so the cluster would not notice image updates and old symlinks could become dangling. After upgrading, you may want to remove those dangling symlinks (that was the case already when you wanted to stop deploying an image).
 
 - The `phpfpm` pool services are much stronger hardened now, most notably:
     - The number of capabilities the service needs was restricted to the ones phpfpm needs to start a pool. If your application does initialization in a `preStart`-hook of the `phpfpm`-service, this will likely break. Create a dedicated oneshot-unit with the correct permissions instead that starts before `phpfpm`.
@@ -643,7 +643,7 @@
 
 - `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
 
-- `programs.regreet` has been renamed to `services.displayManager.regreet`.
+- `programs.regreet` has been renamed to [`services.displayManager.regreet`](#opt-services.displayManager.regreet.enable).
 
 - [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
 
@@ -655,11 +655,11 @@
 
 - [`services.nar-serve.domain`](#opt-services.nar-serve.domain) now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
 
-- `services.pgbackrest` now keeps its lock files in {file}`/run/pgbackrest` instead of {file}`/tmp`, so that pgbackrest and the postgres user share access to them.
+- [`services.pgbackrest`](#opt-services.pgbackrest.enable) now keeps its lock files in {file}`/run/pgbackrest` instead of {file}`/tmp`, so that pgbackrest and the postgres user share access to them.
 
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
-- `services.kanidm` supports declarative entry management via [`services.kanidm.server.entryManagement.migrations`](#opt-services.kanidm.server.entryManagement.migrations) to import `person` and `group` records natively on server startup as a lightweight alternative to `services.kanidm.provision`.
+- `services.kanidm` supports declarative entry management via [`services.kanidm.server.entryManagement.migrations`](#opt-services.kanidm.server.entryManagement.migrations) to import `person` and `group` records natively on server startup as a lightweight alternative to [`services.kanidm.provision`](#opt-services.kanidm.provision.enable).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
   notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
@@ -709,15 +709,15 @@ The above example can be migrated via the following structured code block:
 
 - The new [`programs.ssh.hosts`](#opt-programs.ssh.hosts) option can be used to add `Host` blocks to the client {file}`ssh_config`, keyed by `Host` pattern, instead of writing them by hand via [`programs.ssh.extraConfig`](#opt-programs.ssh.extraConfig). Each block declares an [`programs.ssh.hosts.<name>.order`](#opt-programs.ssh.hosts._name_.order), since `ssh_config` applies the first obtained value for each keyword.
 
-- `services.openssh` now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
+- [`services.openssh`](#opt-services.openssh.enable) now generates a hybrid post-quantum ML-DSA 44/Ed25519 host key at {file}`/etc/ssh/ssh_host_mldsa44_ed25519_key` by default.
 
 - `services.nebula` has been updated for version 1.12:
   - Nebula now creates runtime directories containing control and info sockets at `/var/run/nebula/<network>`.
   - The NixOS module enables both [`tun.use_offloads`](https://nebula.defined.net/docs/config/tun/#tunuse_offloads) and [`listen.udp_offloads`](https://nebula.defined.net/docs/config/listen/#listenudp_offloads) by default for increased performance.
 
-- `services.esphome` has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
+- [`services.esphome`](#opt-services.esphome.enable) has been rewritten to use the new [ESPHome Device Builder](https://github.com/esphome/device-builder) which replaces the previous ESPHome dashboard. Most settings have been converted to equivalent or comparable Device Builder settings. The option `services.esphome.usePing` has been removed since the Device Builder does not have such an option.
 
-- `services.hostapd` gained [`interfaceName`](#opt-services.hostapd.radios._name_.networks._name_.interfaceName) per network, separating the interface name emitted in the hostapd configuration from the network attribute name. Secondary BSSs on different radios can now share an interface name (for example `mld0`) when configured as links of the same Wi-Fi 7 multi-link device with `settings.mld_ap = true`, which is required for MLO support. It defaults to the attribute name, so existing configurations are unchanged.
+- [`services.hostapd`](#opt-services.hostapd.enable) gained [`interfaceName`](#opt-services.hostapd.radios._name_.networks._name_.interfaceName) per network, separating the interface name emitted in the hostapd configuration from the network attribute name. Secondary BSSs on different radios can now share an interface name (for example `mld0`) when configured as links of the same Wi-Fi 7 multi-link device with `settings.mld_ap = true`, which is required for MLO support. It defaults to the attribute name, so existing configurations are unchanged.
 
 - NixOS VM tests now prefer to express durations and timeouts as `datetime.timedelta` values instead of bare numbers. Methods such as `machine.wait_until_succeeds`, `machine.sleep`, `retry`, and `polling_condition` now accept a `timedelta` (e.g., `machine.wait_for_unit("sshd.service", timeout=datetime.timedelta(minutes=1))`). Passing an `int`/`float` as seconds still works but now emits a deprecation warning. Argument names that explicitly defined units were preserved but have had `timedelta` equivalents introduced (`timeout_seconds` → `timeout`, `secs` → `duration`, `seconds_interval` → `interval`).
 
@@ -741,34 +741,34 @@ The above example can be migrated via the following structured code block:
 
 - With [`system.etc.overlay.mutable`](#opt-system.etc.overlay.mutable) set to `false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
-- `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via [`security.polkit.settings.Polkitd.ExpirationSeconds`](#opt-security.polkit.settings.Polkitd.ExpirationSeconds).
+- [`security.run0.persistentAuth`](#opt-security.run0.persistentAuth.enable) options have been added to support persistent Authentication of session. Timeout configurable via [`security.polkit.settings.Polkitd.ExpirationSeconds`](#opt-security.polkit.settings.Polkitd.ExpirationSeconds).
 
 - [`services.phpfpm.pools.<name>.phpOptions`](#opt-services.phpfpm.pools._name_.phpOptions), [`services.phpfpm.phpOptions`](#opt-services.phpfpm.phpOptions) and [`services.httpd.phpOptions`](#opt-services.httpd.phpOptions) are now attribute sets instead of strings.
   Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. by setting [`services.phpfpm.pools.<name>.phpOptions`](#opt-services.phpfpm.pools._name_.phpOptions) to `{ "date.timezone" = "CET"; }`.
 
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
 
-- `boot.loader.systemd-boot` gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
+- [`boot.loader.systemd-boot`](#opt-boot.loader.systemd-boot.enable) gained support for [Automatic Boot Assessment](https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/) via the new [`boot.loader.systemd-boot.bootCounting`](#opt-boot.loader.systemd-boot.bootCounting.enable) options, allowing automatic detection of and recovery from bad NixOS generations. As part of this change, boot loader entries on the ESP/XBOOTLDR partition are now named `nixos-<content-hash>.conf` instead of `nixos-generation-<n>.conf`; existing entries are migrated automatically on the next `nixos-rebuild boot`/`switch`.
 
 - The Wordpress module now supports auto database migrations using wp-cli, which gets triggered after every package version update.
 
 - PHP 8.2 (`pkgs.php82`) has been removed since it has reached its end of life.
 
-- `services.nginx` gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set [`services.nginx.package`](#opt-services.nginx.package) to `pkgs.openresty` instead — the option configures the Lua search path for it too.
+- [`services.nginx`](#opt-services.nginx.enable) gained a [`lua`](#opt-services.nginx.lua.enable) option to enable Lua scripting via OpenResty's lua-nginx-module on a stock nginx, configuring `lua_package_path`/`lua_package_cpath` from the packages listed in [`services.nginx.lua.extraPackages`](#opt-services.nginx.lua.extraPackages). Use this to add Lua to a regular nginx; for the full OpenResty platform (libraries that rely on its bundled lualib, such as `lua-resty-openidc`), set [`services.nginx.package`](#opt-services.nginx.package) to `pkgs.openresty` instead — the option configures the Lua search path for it too.
 
 - `services.nginx.virtualHosts.<name>.locations.<name>` gained a new [`useGrpcErrorPages`](#opt-services.nginx.virtualHosts._name_.locations._name_.useGrpcErrorPages) option. If enabled, it sets up error pages that are valid gRPC messages. This is useful if you proxy gRPC and want to emit errors from nginx, for example when adding authentication on top.
 
 - [`security.polkit.settings`](#opt-security.polkit.settings) added for RFC42 style configuration of the polkitd daemon.
 
-- `security.polkit` now opens the `polkit-agent-helper@` sandbox for U2F and Yubico devices when `security.pam.services.polkit-1.u2f.enable` or `security.pam.services.polkit-1.yubicoAuth` is set.
+- [`security.polkit`](#opt-security.polkit.enable) now opens the `polkit-agent-helper@` sandbox for U2F and Yubico devices when `security.pam.services.polkit-1.u2f.enable` or `security.pam.services.polkit-1.yubicoAuth` is set.
   It previously followed the global [`security.pam.u2f.enable`](#opt-security.pam.u2f.enable) and [`security.pam.yubico.enable`](#opt-security.pam.yubico.enable).
   The per-service options default to the global ones, so only configurations that disable them for `polkit-1` see a change.
 
 - `boot.supportedFilesystems.ntfs` installs `ntfsprogs-plus` instead of `ntfs3g` on kernel version 7.1 and later, unless `boot.supportedFilesystems.ntfs-3g` is explicitly enabled.
 
-- `services.i2pd` has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
+- [`services.i2pd`](#opt-services.i2pd.enable) has been refactored to take [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md)-compliant `settings`. In order to migrate, you will need to move existing config under `settings` and rename them in accordance with the [upstream config format](https://docs.i2pd.website/en/latest/user-guide/configuration/#available-options). In addition, `inTunnels` and `outTunnels` needs to be renamed to `serverTunnels` and `clientTunnels` respectively.
 
-- The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
+- The [`programs.fuse`](#opt-programs.fuse.enable) module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
 - The [Grav CMS][https://getgrav.org/] package `grav` is now deprecated and users are directed to `grav_2`.
   Migrating sites to Grav 2 is a [manual process](https://learn.getgrav.org/20/migration/manual-migration) with this package since the migration plugin cannot modify the Nix store.
@@ -781,11 +781,11 @@ The above example can be migrated via the following structured code block:
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
 
-- `services.gitlab.registry` now uses PostgreSQL as database storage for new installations and supports old installations that use the filesystem as metadata storage. It creates the required PostgreSQL database and user. Users can manually migrate their filesystem based metadata storage. See [GitLab Container Registry Migration to database metadata store](#module-services-gitlab-registry-database-migration).
+- [`services.gitlab.registry`](#opt-services.gitlab.registry.enable) now uses PostgreSQL as database storage for new installations and supports old installations that use the filesystem as metadata storage. It creates the required PostgreSQL database and user. Users can manually migrate their filesystem based metadata storage. See [GitLab Container Registry Migration to database metadata store](#module-services-gitlab-registry-database-migration).
 
-- `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`. The socket is owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).
+- [`services.fail2ban`](#opt-services.fail2ban.enable) now supports systemd socket activation via `fail2ban.socket`. The socket is owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).
 
-- `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
+- [`services.prometheus.exporters.fail2ban`](#opt-services.prometheus.exporters.fail2ban.enable) now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
@@ -821,6 +821,6 @@ The above example can be migrated via the following structured code block:
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
   If your environment requires strict reverse path filtering, you must now explicitly configure it by setting [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) to `"strict"`.
 
-- `services.photoprism` installations that are upgrading to version `260919-28c46a116` or later are advised to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script.
+- [`services.photoprism`](#opt-services.photoprism.enable) installations that are upgrading to version `260919-28c46a116` or later are advised to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script.
 
 - `healthchecks` now natively supports `*_FILE` options for all secrets, and the prior package experienced breakage related to its manual handling of these secret files, so the manual process was removed and users will need to configure out-of-store secrets through conventional means (e.g. sops, agenix, etc.)
