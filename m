From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/doc: correct 26.11 release notes
Date: Wed, 02 Dec 2026 18:18:39 +0000
Message-ID: <596738.patch.008fde6ad37f@nixpkgs.nixlore.dev>
In-Reply-To: <596738@nixpkgs.nixlore.dev>
References: <596738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596738/commits/008fde6ad37f76ce7e187fcb5a239959c562de12
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I6a957c3159a6cd194f7961370d14a2396a6a6964
(cherry picked from commit a4589f2d409e35a5f4895df8a7f42a0be1b45bf2)
---
 .../manual/release-notes/rl-2611.section.md    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b4665202b8c0..e4d22ae500fa 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -416,14 +416,14 @@
 
 - `services.alps` has been rewritten, see [upstream repository](https://github.com/migadu/alps) for configuration.
 
-- Nginx no longer includes the unmaintained dav module per default.
-  If you happened to use it via a `dav_*` directive, you can include it with `services.nginx.additionalModules = [ pkgs.nginxModules.dav ]` again.
+- Nginx no longer includes the third-party `nginx-dav-ext-module` by default. The built-in HTTP DAV module is unchanged.
+  If you use a directive from the extension, such as `dav_ext_methods`, add `services.nginx.additionalModules = [ pkgs.nginxModules.dav ];`.
 
 - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
 
 - `services.pid-fan-controller` no longer provides deep configuration rewriting and adheres now fully to RFC42.
 
-- `strongSwan` has been updated to 6.1.0, which defaults to only accepts IKEv2 connections as responder.
+- `strongSwan` has been updated to 6.1.0. The package is built without IKEv1 support.
 
 - `hime` has been removed, please consider `fcitx5` with input method modules, for examples: `fcitx5-array` or `fcitx5-anthy`.
 
@@ -681,7 +681,7 @@
 
 - NixOS tests using `systemd-nspawn` containers now support graphical X11 applications, including keyboard input, screenshots, and OCR. The [interactive test driver](#sec-nixos-test-interactive-graphical) opens each container's default X11 display in TigerVNC for observation and input.
 
-- The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`program.fish.interactiveShellInit`.
+- The {option}`programs.fish.shellFunctions` option can now be used to create custom fish functions in a structured manner, as opposed to concatenating strings with {option}`programs.fish.interactiveShellInit`.
 :::{.example}
 # Migrating fish functions to `programs.fish.shellFunctions`
 
@@ -779,7 +779,7 @@ The above example can be migrated via the following structured code block:
 
 - The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
-- The [Grav CMS][https://getgrav.org/] package `grav` is now deprecated and users are directed to `grav_2`.
+- The [Grav CMS](https://getgrav.org/) package `grav` is now deprecated and users are directed to `grav_2`.
   Migrating sites to Grav 2 is a [manual process](https://learn.getgrav.org/20/migration/manual-migration) with this package since the migration plugin cannot modify the Nix store.
   The [`services.grav.package`](#opt-services.grav.package) option defaults to `pkgs.grav_2` if [`system.stateVersion`](#opt-system.stateVersion) >=26.11.
 
@@ -812,12 +812,12 @@ The above example can be migrated via the following structured code block:
 
 - `programs.kdeconnect` gained an [`openFirewall`](#opt-programs.kdeconnect.openFirewall) option (defaults to `true`, preserving previous behavior), allowing the firewall ports (1714-1764) to be opened independently of installing the package.
 
-- The latest available version of Nextcloud is v34 (available as `pkgs.nextcloud34`). The installation logic is as follows:
+- The latest available version of Nextcloud is v35 (available as `pkgs.nextcloud35`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
-  - If `system.stateVersion` is >=26.11, `pkgs.nextcloud34` will be installed by default.
-  - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.05, `pkgs.nextcloud33` will be installed by default.
+  - If `system.stateVersion` is 26.11 or later, `pkgs.nextcloud35` will be installed by default.
+  - If `system.stateVersion` is at least 26.05 but older than 26.11, `pkgs.nextcloud33` will be installed by default.
   - `nextcloud32` is EOL and was thus removed.
-  - Please note that an upgrade from v32 (or older) to v34 directly is not possible. Please upgrade to `nextcloud33` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring `services.nextcloud.package = pkgs.nextcloud33;`.
+  - Nextcloud prohibits skipping major versions. If you are running v32, upgrade to v33 by setting `services.nextcloud.package = pkgs.nextcloud33;`. To upgrade from v33 to v35, first set `services.nextcloud.package = pkgs.nextcloud34;` and let the background migrations finish. If you are running a version older than v32, complete the earlier upgrade steps on a NixOS release that still packages those versions. See the [Nextcloud upgrade guide](https://docs.nextcloud.com/server/35/admin_manual/maintenance/upgrade.html).
 
 - `trilium-desktop` and `trilium-server` have been updated to 0.104.0. This release includes security hardening fixes that may break functionality. [See upstream release note for details](https://github.com/TriliumNext/Trilium/releases/tag/v0.104.0).
 
