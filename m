From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/doc/rl-2611: link options in assignments
Date: Fri, 13 Nov 2026 14:05:31 +0000
Message-ID: <587695.patch.c9d8fee604fb@nixpkgs.nixlore.dev>
In-Reply-To: <587695@nixpkgs.nixlore.dev>
References: <587695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587695/commits/c9d8fee604fb4d9702ef9fd41b21866b260cf784
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite inline assignments like `option = value` as "set <option> to
`value`", so the option name can be linked to its entry in the options
manual.

Comparisons like `>=` and assignments to freeform `settings` keys or
removed options are left unchanged.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 .../manual/release-notes/rl-2611.section.md   | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 993751a014c7..d34734346967 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -307,7 +307,7 @@
   [Stirling PDF User License](https://github.com/Stirling-Tools/Stirling-PDF/blob/v3.1.0/app/proprietary/LICENSE).
   Its package metadata now marks this build unfree, so users must allow unfree
   packages and review the upstream terms. Users who want the MIT-only build can
-  set `services.stirling-pdf.package = pkgs.stirling-pdf-free;`.
+  set [`services.stirling-pdf.package`](#opt-services.stirling-pdf.package) to `pkgs.stirling-pdf-free`.
   That build has no built-in login; restrict access through another trusted
   authentication layer before exposing it to other users.
 - `services.autobrr.secretFile` has been removed, as autobrr no longer uses a session secret since version 1.82.0. Remove the option from your configuration.
@@ -333,7 +333,7 @@
   [`services.opentelemetry-collector.validateConfigOverrides`](#opt-services.opentelemetry-collector.validateConfigOverrides) to override the
   affected properties for validation only, for example
   `[ "extensions::bearertokenauth::token=stub" ]`, or set
-  `services.opentelemetry-collector.validateConfigFile = false` to opt out.
+  [`services.opentelemetry-collector.validateConfigFile`](#opt-services.opentelemetry-collector.validateConfigFile) to `false` to opt out.
 
 - LaSuite Docs has been upgraded to 6.x. The collaboration server has been replaced
   by a new component. Before rolling out the update, read the guide on how to
@@ -350,7 +350,7 @@
   Users not using declarative plugins are not affected since Grafana installs those into
   the default plugin-path that is used unless declarative plugins are used.
 
-- `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set `boot.kernelParams = [ "vga=0x317" "nomodeset" ];` directly.
+- `boot.vesa` has been removed. It was deprecated in 2020 because Xorg now works better with kernel modesetting. If you still need the legacy VESA 800x600 fallback, set [`boot.kernelParams`](#opt-boot.kernelParams) to `[ "vga=0x317" "nomodeset" ]` directly.
 
 - `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.
 
@@ -412,7 +412,7 @@
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
 - Nginx no longer includes the unmaintained dav module per default.
-  If you happened to use it via a `dav_*` directive, you can include it with `services.nginx.additionalModules = [ pkgs.nginxModules.dav ]` again.
+  If you happened to use it via a `dav_*` directive, you can include it again by adding `pkgs.nginxModules.dav` to [`services.nginx.additionalModules`](#opt-services.nginx.additionalModules).
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
@@ -462,7 +462,7 @@
     [`services.gitea.settings.server.ROOT_URL`](#opt-services.gitea.settings.server.ROOT_URL) must now be set.
 
   - Upstream disabled self-registration by default.
-    To allow users to register by themselves, `services.gitea.settings.service.DISABLE_REGISTRATION = false` must be set.
+    To allow users to register by themselves, [`services.gitea.settings.service.DISABLE_REGISTRATION`](#opt-services.gitea.settings.service.DISABLE_REGISTRATION) must be set to `false`.
 
   - Completed Actions runs are now deleted per default after 400 days.
     `services.gitea.settings.actions.RUN_RETENTION_DAYS` can be set to customize this.
@@ -558,7 +558,7 @@
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
-- `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require `services.keycloak.database.createLocally = false`.
+- `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require setting [](#opt-services.keycloak.database.createLocally) to `false`.
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
@@ -603,7 +603,7 @@
   - The queue runner, the builder and `hydra-ad-hoc` can export OpenTelemetry traces, see [services.hydra.queueRunner.otel.enable](#opt-services.hydra.queueRunner.otel.enable), [services.hydra-builder.otel.enable](#opt-services.hydra-builder.otel.enable) and [services.hydra.adHoc.otel.enable](#opt-services.hydra.adHoc.otel.enable).
   - [services.hydra.tracker](#opt-services.hydra.tracker) is now written to `hydra.conf`. It previously had no effect, since Hydra stopped reading `HYDRA_TRACKER` in 2022.
 
-- The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting `services.power-profiles-daemon.enable = true`.
+- The COSMIC desktop module now enables by default `system76-power` and `system76-scheduler` following upstream recommended packages. The previous power managment service can be enabled back by setting [`services.power-profiles-daemon.enable`](#opt-services.power-profiles-daemon.enable) to `true`.
 
 - Dank Linux has been renamed to [Dux Labs](https://duxlabs.dev) and the suite packages has been updated to `v2.0.0`.
   - The suite packages have been renamed: `dms-shell` to `dux-shell`, `dms-greeter` to `dux-greeter`, `dankcalendar` to `dux-calendar`, `dsearch` to `dux-search`, and `dgop` to `dux-gop`.
@@ -647,7 +647,7 @@
 
 - [`programs.hyprland`](#opt-programs.hyprland.enable) no longer installs a `cap_sys_nice` security wrapper for `Hyprland`. Since 0.57.0, Hyprland requests realtime scheduling from rtkit instead, so the module now enables [`security.rtkit`](#opt-security.rtkit.enable) by default.
 
-- [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `environment.systemPackages = [ pkgs.gnome-themes-extra ];` if the rest of your environment relies on them.
+- [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `pkgs.gnome-themes-extra` to [`environment.systemPackages`](#opt-environment.systemPackages) if the rest of your environment relies on them.
 
 - `services.keycloak` can now connect to MySQL and MariaDB over a Unix socket, like PostgreSQL, by setting [](#opt-services.keycloak.database.host) to the socket file. The `junixsocket` plugins are now added automatically whenever `host` is a socket path, so manually added ones can be removed from [](#opt-services.keycloak.plugins).
 
@@ -739,12 +739,12 @@ The above example can be migrated via the following structured code block:
 
 - [`security.run0.enableSudoAlias`](#opt-security.run0.enableSudoAlias) now uses the `run0-sudo-shim` instead of a shell-script to improve compatibility.
 
-- With `system.etc.overlay.mutable = false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
+- With [`system.etc.overlay.mutable`](#opt-system.etc.overlay.mutable) set to `false`, NixOS now ships an empty `/etc/machine-id` in the image. Previously the file was absent and systemd logged `System cannot boot: Missing /etc/machine-id and /etc/ is read-only` while `ConditionFirstBoot` fired on every boot. With this change, systemd now overlays a transient ID from `/run/machine-id` for the session, and `systemd-machine-id-commit.service` has `ConditionFirstBoot` so it writes the machine-id through to a persistent backing file when one is bind-mounted over `/etc/machine-id`. To persist the machine-id across reboots, bind-mount a writable file containing `uninitialized` over `/etc/machine-id` from the initrd, or set `systemd.machine_id=` on the kernel command line (use `systemd.machine_id=firmware` to derive a stable ID on hardware that supports it).
 
 - `security.run0.persistentAuth` options have been added to support persistent Authentication of session. Timeout configurable via [`security.polkit.settings.Polkitd.ExpirationSeconds`](#opt-security.polkit.settings.Polkitd.ExpirationSeconds).
 
 - [`services.phpfpm.pools.<name>.phpOptions`](#opt-services.phpfpm.pools._name_.phpOptions), [`services.phpfpm.phpOptions`](#opt-services.phpfpm.phpOptions) and [`services.httpd.phpOptions`](#opt-services.httpd.phpOptions) are now attribute sets instead of strings.
-  Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. `services.phpfpm.pools.<name>.phpOptions = { "date.timezone" = "CET"; };`.
+  Supplying the PHP configuration as strings is still supported for this release but prints a deprecation warning and will be removed in a future release. Please migrate, e.g. by setting [`services.phpfpm.pools.<name>.phpOptions`](#opt-services.phpfpm.pools._name_.phpOptions) to `{ "date.timezone" = "CET"; }`.
 
 - [`virtualisation.qemu.firmware.enable`](#opt-virtualisation.qemu.firmware.enable) has been added to install QEMU firmware descriptors to {file}`/etc/qemu/firmware`, making the corresponding firmware images discoverable by tools such as `systemd-vmspawn`. By default this exposes the firmware bundled with QEMU. Further firmware can be added via [`virtualisation.qemu.firmware.packages`](#opt-virtualisation.qemu.firmware.packages), for example the new `OVMF-amdsev` and `OVMF-inteltdx` packages, which provide UEFI firmware for AMD SEV-SNP and Intel TDX confidential VMs.
 
@@ -793,7 +793,7 @@ The above example can be migrated via the following structured code block:
 
 - `services.nftables` now stores rules to be deleted on reload in the "nftables" `RuntimeDirectory`. `/var/lib/nftables` is no longer used and `StateDirectory` directive was removed from the unit.
 
-- The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
+- The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour by setting [`security.wrappers.newuidmap.capabilities`](#opt-security.wrappers._name_.capabilities) to `lib.mkForce "cap_setuid,cap_setfcap+ep"`.
 
 - Added [`virtualisation.oci-containers.containers.<name>.tmpFs`](#opt-virtualisation.oci-containers.containers._name_.tmpFs) to configure `tmpfs` mounts on OCI containers. Refer to the [Docker engine documentation](https://docs.docker.com/engine/storage/tmpfs/) for the full list of mount options.
 
@@ -808,18 +808,18 @@ The above example can be migrated via the following structured code block:
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.11, `pkgs.nextcloud34` will be installed by default.
   - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.05, `pkgs.nextcloud33` will be installed by default.
   - `nextcloud32` is EOL and was thus removed.
-  - Please note that an upgrade from v32 (or older) to v34 directly is not possible. Please upgrade to `nextcloud33` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring `services.nextcloud.package = pkgs.nextcloud33;`.
+  - Please note that an upgrade from v32 (or older) to v34 directly is not possible. Please upgrade to `nextcloud33` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by setting [`services.nextcloud.package`](#opt-services.nextcloud.package) to `pkgs.nextcloud33`.
 
 - `trilium-desktop` and `trilium-server` have been updated to 0.104.0. This release includes security hardening fixes that may break functionality. [See upstream release note for details](https://github.com/TriliumNext/Trilium/releases/tag/v0.104.0).
 
-- `nix` now supports running in "daemonless" mode by setting `nix.daemon.enable = false`. Under this mode all store operations must go through the [local store type](https://nix.dev/manual/nix/latest/store/types/local-store), which typically requires root permissions.
+- `nix` now supports running in "daemonless" mode by setting [`nix.daemon.enable`](#opt-nix.daemon.enable) to `false`. Under this mode all store operations must go through the [local store type](https://nix.dev/manual/nix/latest/store/types/local-store), which typically requires root permissions.
 
 - `nix` build logs older than a given age can now be automatically deleted by setting the [`nix.buildLogRetention`](#opt-nix.buildLogRetention) option to a systemd time span (as described by {manpage}`systemd.time(7)`).
 
 - [Hister](https://github.com/asciimoo/hister), a web history service offering blazing fast, content-based search across visited websites. Available as [services.hister](#opt-services.hister.enable).
 
 - The default of [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) changed to `"loose"` to align with upstream systemd.
-  If your environment requires strict reverse path filtering, you must now explicitly configure it with `networking.firewall.checkReversePath = "strict";`.
+  If your environment requires strict reverse path filtering, you must now explicitly configure it by setting [`networking.firewall.checkReversePath`](#opt-networking.firewall.checkReversePath) to `"strict"`.
 
 - `services.photoprism` installations that are upgrading to version `260919-28c46a116` or later are advised to [migrate their library](https://docs.photoprism.app/user-guide/ai/face-recognition/#upgrading-an-existing-library) to take advantage of the newer face detection and embedding models. This can be done by using the `photoprism-manage` script.
 
