From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/doc/rl-2611: link module names to their manual chapter
Date: Fri, 13 Nov 2026 14:05:34 +0000
Message-ID: <587695.patch.24d599f41b50@nixpkgs.nixlore.dev>
In-Reply-To: <587695@nixpkgs.nixlore.dev>
References: <587695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587695/commits/24d599f41b5075c8e1fc28f5303d734bff9aff07
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mentions of a module left unlinked because the entry already links
one of its options are linked to the module's chapter in the manual,
where it has one.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 53f60ca33c2d..48951613e8fd 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -558,7 +558,7 @@
 
 - `services.quake3-server.port` has been removed in favor of the structured [](#opt-services.quake3-server.settings.net_port) option. Use `services.quake3-server.settings.net_port` to set any custom UDP port directly.
 
-- `services.keycloak` now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require setting [](#opt-services.keycloak.database.createLocally) to `false`.
+- [`services.keycloak`](#module-services-keycloak) now connects to the database created by [](#opt-services.keycloak.database.createLocally), which is enabled by default, over the Unix socket with socket authentication. [](#opt-services.keycloak.database.passwordFile) is no longer needed for it, and existing MySQL and MariaDB users are switched to socket authentication automatically. `createLocally` was previously silently ignored when `host` was changed, as were `name` and `username`; it now requires [](#opt-services.keycloak.database.host) to be a socket path and [](#opt-services.keycloak.database.name) and [](#opt-services.keycloak.database.username) to be `keycloak`. External or self-provisioned databases require setting [](#opt-services.keycloak.database.createLocally) to `false`.
 
 - Package `overseerr` has been removed as the `overseerr` and `jellyseerr` projects were merged under `seerr`.
 
@@ -639,9 +639,9 @@
     - Allowed syscalls are restricted to [`@system-service`](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#id-1.15.2.1.2.8.2).
     - `phpfpm` still starts as root, so access to a lot of system-level resources is blocked now (e.g. clock, kernel modules, namespaces).
 
-- `services.cassandra` now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
+- [`services.cassandra`](#module-services-cassandra) now writes JVM crash logs (`hs_err_pid*.log`) to [`services.cassandra.homeDir`](#opt-services.cassandra.homeDir) instead of `/tmp`.
 
-- `services.cassandra` now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
+- [`services.cassandra`](#module-services-cassandra) now runs with `PrivateTmp`. Cassandra keeps no durable or high-traffic data in `/tmp`, so this change only improves the security posture, but at the cost of ease of access to some diagnostic files. The private `/tmp` is a directory on the same file system as before, and systemd removes it when the service stops. See [](#module-services-cassandra-diagnostics) for the files that this affects, and for the commands that now need to run in the mount namespace of the service.
 
 - `programs.regreet` has been renamed to [`services.displayManager.regreet`](#opt-services.displayManager.regreet.enable).
 
@@ -649,7 +649,7 @@
 
 - [`services.displayManager.regreet.theme.package`](#opt-services.displayManager.regreet.theme.package) no longer defaults to `gnome-themes-extra`. GTK4 resolves the `Adwaita`, `Adwaita-dark` and `HighContrast` theme names itself, so regreet no longer installs those theme files system-wide. Add `pkgs.gnome-themes-extra` to [`environment.systemPackages`](#opt-environment.systemPackages) if the rest of your environment relies on them.
 
-- `services.keycloak` can now connect to MySQL and MariaDB over a Unix socket, like PostgreSQL, by setting [](#opt-services.keycloak.database.host) to the socket file. The `junixsocket` plugins are now added automatically whenever `host` is a socket path, so manually added ones can be removed from [](#opt-services.keycloak.plugins).
+- [`services.keycloak`](#module-services-keycloak) can now connect to MySQL and MariaDB over a Unix socket, like PostgreSQL, by setting [](#opt-services.keycloak.database.host) to the socket file. The `junixsocket` plugins are now added automatically whenever `host` is a socket path, so manually added ones can be removed from [](#opt-services.keycloak.plugins).
 
 - `services.harmonia` gained [`gc`](#opt-services.harmonia.gc.enable) options that run `harmonia-gc`, a faster reimplementation of `nix-collect-garbage`, either on demand via `harmonia-gc.service` or on a timer with [`services.harmonia.gc.automatic`](#opt-services.harmonia.gc.automatic) as an alternative to [`nix.gc.automatic`](#opt-nix.gc.automatic).
 
@@ -777,7 +777,7 @@ The above example can be migrated via the following structured code block:
 - The implementation of [`services.btrfs.autoScrub`](#opt-services.btrfs.autoScrub.enable) has been refactored to use systemd templates.
   As part of this change, mountpoints to be scrubbed are now automatically mounted (if not already mounted) when the unit is started.
 
-- `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
+- [`services.plausible`](#module-services-plausible) can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
 
