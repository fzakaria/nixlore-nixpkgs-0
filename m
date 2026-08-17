From: "Robert Helgesson" <robert@rycee.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/grav: default to grav_2 at state version >=26.11
Date: Mon, 17 Aug 2026 17:22:17 +0000
Message-ID: <553677.patch.2568ecf1af5c@nixpkgs.nixlore.dev>
In-Reply-To: <553677@nixpkgs.nixlore.dev>
References: <553677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553677/commits/2568ecf1af5c5549405c9b0efe4284647ad13485
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2611.section.md  |  4 ++++
 nixos/modules/services/web-apps/grav.nix         | 16 +++++++++++++++-
 nixos/tests/all-tests.nix                        |  1 +
 nixos/tests/web-apps/grav.nix                    | 11 +++++++----
 pkgs/by-name/gr/grav_2/package.nix               |  5 +++++
 5 files changed, 32 insertions(+), 5 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 94067e8ab99a..dac36352bdda 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -314,6 +314,10 @@
 
 - The `programs.fuse` module, which provides the `fusermount3` executable and the `/etc/fuse.conf` config file, is now opt-in. The obligation to enable it has been shifted to its various consumers (e.g. gvfs, flatpak, appimage, sshfs). This can break fuse consumers at runtime, that don't explicitly declare that dependency with a module, e.g the mounting functionality in various backup tools (borg, restic, rclone, ...).
 
+- The [Grav CMS][https://getgrav.org/] package `grav` is now deprecated and users are directed to `grav_2`.
+  Migrating sites to Grav 2 is a [manual process](https://learn.getgrav.org/20/migration/manual-migration) with this package since the migration plugin cannot modify the Nix store.
+  The [`services.grav.package`](#opt-services.grav.package) option defaults to `pkgs.grav_2` if [`system.stateVersion`](#opt-system.stateVersion) >=26.11.
+
 - `services.plausible` can now again seed an initial admin user declaratively via [`services.plausible.adminUser.email`](#opt-services.plausible.adminUser.email).
   This makes fully declarative deployments safer: Otherwise the user needed to either accept Plausible's unauthenticated "first launch" setup wizard, which lets anyone reaching the instance create the first admin account, or do more work (deploying with NixOS's default binding to `localhost` without exposing it publicly, going through the wizard, and then deploying Plausible exposed to the Internet).
   This option was previously removed with NixOS 25.05 due to an upstream Plausible change making declarative admin creation more difficult, but this change re-implements the admin creation directly.
diff --git a/nixos/modules/services/web-apps/grav.nix b/nixos/modules/services/web-apps/grav.nix
index 4feb67cfcadf..671fd60737b0 100644
--- a/nixos/modules/services/web-apps/grav.nix
+++ b/nixos/modules/services/web-apps/grav.nix
@@ -40,7 +40,21 @@ in
   options.services.grav = {
     enable = mkEnableOption "grav";
 
-    package = mkPackageOption pkgs "grav" { };
+    package =
+      let
+        stateVersionAtLeast = lib.versionAtLeast config.system.stateVersion;
+      in
+      mkPackageOption pkgs "grav" {
+        default = if stateVersionAtLeast "26.11" then "grav_2" else "grav";
+      }
+      // {
+        defaultText = lib.literalExpression ''
+          if versionAtLeast config.system.stateVersion "26.11" then
+            pkgs.grav_2
+          else
+            pkgs.grav
+        '';
+      };
 
     root = mkOption {
       type = types.path;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index dcc398ed4064..e7276e362108 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -783,6 +783,7 @@ in
   grafana = handleTest ./grafana { };
   grafana-to-ntfy = runTest ./grafana-to-ntfy.nix;
   graphite = runTest ./graphite.nix;
+  grav = runTest ./web-apps/grav.nix;
   graylog = runTest ./graylog.nix;
   greetd-no-shadow = runTest ./greetd-no-shadow.nix;
   grocy = runTest ./grocy.nix;
diff --git a/nixos/tests/web-apps/grav.nix b/nixos/tests/web-apps/grav.nix
index ff371be7a7d5..d566788ee219 100644
--- a/nixos/tests/web-apps/grav.nix
+++ b/nixos/tests/web-apps/grav.nix
@@ -1,12 +1,15 @@
-{ pkgs, ... }:
+{ ... }:
 {
   name = "grav";
 
-  nodes = {
+  containers = {
     machine =
       { pkgs, ... }:
       {
-        services.grav.enable = true;
+        services.grav = {
+          enable = true;
+          package = pkgs.grav_2;
+        };
       };
   };
 
@@ -17,7 +20,7 @@
 
     # The first request to a fresh install should result in a redirect to the
     # admin page, where the user is expected to set up an admin user.
-    actual = machine.succeed("curl -v --stderr - http://localhost/", timeout=10).splitlines()
+    actual = machine.succeed("curl -v --stderr - http://localhost/").splitlines()
     expected = "< Location: /admin"
     assert expected in actual, \
       f"unexpected reply from Grav: '{actual}'"
diff --git a/pkgs/by-name/gr/grav_2/package.nix b/pkgs/by-name/gr/grav_2/package.nix
index 920031b1081d..5f1adcfc3001 100644
--- a/pkgs/by-name/gr/grav_2/package.nix
+++ b/pkgs/by-name/gr/grav_2/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
+  nixosTests,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,6 +34,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.tests = {
+    grav = nixosTests.grav;
+  };
+
   meta = {
     description = "Fast, simple, and flexible, file-based web platform";
     homepage = "https://getgrav.com";
