From: "Lorenzo Manacorda" <lorenzo@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/doc/rl-2611: spell out stateVersion comparisons
Date: Fri, 13 Nov 2026 14:05:33 +0000
Message-ID: <587695.patch.6fb47046b531@nixpkgs.nixlore.dev>
In-Reply-To: <587695@nixpkgs.nixlore.dev>
References: <587695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587695/commits/6fb47046b531d28788981ed8d2f55416f38d4f1b
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace `>=` comparisons against `system.stateVersion` with "26.11 or
later", matching the existing "older than 26.11" wording, and link the
remaining unlinked mention.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b58fd0654538..53f60ca33c2d 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -4,7 +4,7 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- The default PostgreSQL version for new NixOS installations (i.e. with `system.stateVersion >= 26.11`) is v18.
+- The default PostgreSQL version for new NixOS installations (i.e. with [`system.stateVersion`](#opt-system.stateVersion) 26.11 or later) is v18.
 
 - The {file}`nixexprs.tar.xz` tarball will be discontinued together with Nixpkgs
   27.05 after 2027-12-31. Migrate to the {file}`nixexprs.tar.zst` tarball
@@ -772,7 +772,7 @@ The above example can be migrated via the following structured code block:
 
 - The [Grav CMS][https://getgrav.org/] package `grav` is now deprecated and users are directed to `grav_2`.
   Migrating sites to Grav 2 is a [manual process](https://learn.getgrav.org/20/migration/manual-migration) with this package since the migration plugin cannot modify the Nix store.
-  The [`services.grav.package`](#opt-services.grav.package) option defaults to `pkgs.grav_2` if [`system.stateVersion`](#opt-system.stateVersion) >=26.11.
+  The [`services.grav.package`](#opt-services.grav.package) option defaults to `pkgs.grav_2` if [`system.stateVersion`](#opt-system.stateVersion) is 26.11 or later.
 
 - The implementation of [`services.btrfs.autoScrub`](#opt-services.btrfs.autoScrub.enable) has been refactored to use systemd templates.
   As part of this change, mountpoints to be scrubbed are now automatically mounted (if not already mounted) when the unit is started.
@@ -805,8 +805,8 @@ The above example can be migrated via the following structured code block:
 
 - The latest available version of Nextcloud is v34 (available as `pkgs.nextcloud34`). The installation logic is as follows:
   - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
-  - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.11, `pkgs.nextcloud34` will be installed by default.
-  - If [`system.stateVersion`](#opt-system.stateVersion) is >=26.05, `pkgs.nextcloud33` will be installed by default.
+  - If [`system.stateVersion`](#opt-system.stateVersion) is 26.11 or later, `pkgs.nextcloud34` will be installed by default.
+  - If [`system.stateVersion`](#opt-system.stateVersion) is 26.05 or later, `pkgs.nextcloud33` will be installed by default.
   - `nextcloud32` is EOL and was thus removed.
   - Please note that an upgrade from v32 (or older) to v34 directly is not possible. Please upgrade to `nextcloud33` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by setting [`services.nextcloud.package`](#opt-services.nextcloud.package) to `pkgs.nextcloud33`.
 
