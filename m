From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Wed, 23 Jul 2025 19:42:53 +0000
Message-ID: <427845.patch.a77e2c167239@nixpkgs.nixlore.dev>
In-Reply-To: <427845@nixpkgs.nixlore.dev>
References: <427845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427845/commits/a77e2c167239726fb7c7944c245e720b058d760c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To avoid serving the (default) SQLite database, set MEDIA_ROOT to a sub
directory of the data path. See
https://github.com/NixOS/nixpkgs/issues/338339 for details

Co-authored-by: bas <bas@noemail.invalid>
Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/doc/manual/redirects.json               | 12 +++
 .../manual/release-notes/rl-2605.section.md   |  2 +
 .../modules/services/misc/tandoor-recipes.md  | 19 ++++
 .../modules/services/misc/tandoor-recipes.nix | 22 ++++-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/tandoor-recipes-media.nix         | 91 +++++++++++++++++++
 pkgs/by-name/ta/tandoor-recipes/package.nix   |  2 +-
 7 files changed, 143 insertions(+), 6 deletions(-)
 create mode 100644 nixos/modules/services/misc/tandoor-recipes.md
 create mode 100644 nixos/tests/tandoor-recipes-media.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index e96bdf6d245f..5dd832354fef 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -62,6 +62,12 @@
   "module-boot-plymouth-tpm2-totp-quick-start-enable": [
     "index.html#module-boot-plymouth-tpm2-totp-quick-start-enable"
   ],
+  "module-services-tandoor-recipes-migrating-media-option-1": [
+    "index.html#module-services-tandoor-recipes-migrating-media-option-1"
+  ],
+  "module-services-tandoor-recipes-migrating-media-option-2": [
+    "index.html#module-services-tandoor-recipes-migrating-media-option-2"
+  ],
   "sec-override-nixos-test": [
     "index.html#sec-override-nixos-test"
   ],
@@ -1122,6 +1128,12 @@
   "module-services-samba-configuring-file-share": [
     "index.html#module-services-samba-configuring-file-share"
   ],
+  "module-services-tandoor-recipes": [
+    "index.html#module-services-tandoor-recipes"
+  ],
+  "module-services-tandoor-recipes-migrating-media": [
+    "index.html#module-services-tandoor-recipes-migrating-media"
+  ],
   "module-services-litestream": [
     "index.html#module-services-litestream"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index f30935952c8a..146e4a69f02d 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -40,6 +40,8 @@
 
 - `services.crabfit` was removed because its upstream packages are unmaintained and insecure.
 
+- `services.tandoor-recipes` now uses a sub-directory for media files by default starting with `26.05`. Existing setups should move media files out of the data directory and adjust `services.tandoor-recipes.extraConfig.MEDIA_ROOT` accordingly. See [Migrating media files for pre 26.05 installations](#module-services-tandoor-recipes-migrating-media).
+
 - `services.kubernetes.addons.dns.coredns` has been renamed to `services.kubernetes.addons.dns.corednsImage` and now expects a
 package instead of attrs. Now, by default, nixpkgs.coredns in conjunction with dockerTools.buildImage is used, instead
 of pulling the upstream container image from Docker Hub. If you want the old behavior, you can set:
diff --git a/nixos/modules/services/misc/tandoor-recipes.md b/nixos/modules/services/misc/tandoor-recipes.md
new file mode 100644
index 000000000000..762ab56c5c6d
--- /dev/null
+++ b/nixos/modules/services/misc/tandoor-recipes.md
@@ -0,0 +1,19 @@
+# Tandoor Recipes {#module-services-tandoor-recipes}
+
+## Dealing with `MEDIA_ROOT` for installations prior 26.05 {#module-services-tandoor-recipes-migrating-media}
+
+See https://github.com/NixOS/nixpkgs/issues/338339 for some background.
+
+### Option 1: Migrate media to new `MEDIA_ROOT` {#module-services-tandoor-recipes-migrating-media-option-1}
+
+1. Stop the currently running service: `systemctl stop tandoor-recipes.service`
+2. Create a media folder. NixOS `26.05` creates the media path at `/var/lib/tandoor-recipes/media` by default, but you may choose any other path as well. `mkdir -p /var/lib/tandoor-recipes/media`
+3. Move existing media to the new path: `mv /var/lib/tandoor-recipes/{files,recipes} /var/lib/tandoor-recipes/media`
+4. Set `services.tandoor-recipes.extraConfig.MEDIA_ROOT = "/var/lib/tandoor-recipes/media";` in your NixOS configuration (not needed if `system.stateVersion >= 26.05`).
+5. Rebuild and switch!
+
+These changes can be reverted by moving the files back into the state directory.
+
+### Option 2: Keep existing directory (may be insecure) {#module-services-tandoor-recipes-migrating-media-option-2}
+
+To keep the existing directory, set `services.tandoor-recipes.extraConfig.MEDIA_ROOT = "/var/lib/tandoor-recipes";`.
diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
index 549b3ad5fa3d..8f8267e294bc 100644
--- a/nixos/modules/services/misc/tandoor-recipes.nix
+++ b/nixos/modules/services/misc/tandoor-recipes.nix
@@ -7,13 +7,15 @@
 let
   cfg = config.services.tandoor-recipes;
   pkg = cfg.package;
+  stateDir = "/var/lib/tandoor-recipes";
+  useNewMediaRoot = lib.versionAtLeast config.system.stateVersion "26.05";
 
   # SECRET_KEY through an env file
   env = {
     GUNICORN_CMD_ARGS = "--bind=${cfg.address}:${toString cfg.port}";
     DEBUG = "0";
     DEBUG_TOOLBAR = "0";
-    MEDIA_ROOT = "/var/lib/tandoor-recipes";
+    MEDIA_ROOT = "${stateDir}${lib.optionalString useNewMediaRoot "/media"}";
   }
   // lib.optionalAttrs (config.time.timeZone != null) {
     TZ = config.time.timeZone;
@@ -26,12 +28,15 @@ let
     # UID is a read-only shell variable
     eval "$(${config.systemd.package}/bin/systemctl show -pUID,GID,MainPID tandoor-recipes.service | tr '[:upper:]' '[:lower:]')"
     exec ${pkgs.util-linux}/bin/nsenter \
-      -t $mainpid -m -S $uid -G $gid --wdns=${env.MEDIA_ROOT} \
+      -t $mainpid -m -S $uid -G $gid --wdns=${stateDir} \
       ${pkg}/bin/tandoor-recipes "$@"
   '';
 in
 {
-  meta.maintainers = with lib.maintainers; [ jvanbruegge ];
+  meta = {
+    maintainers = with lib.maintainers; [ jvanbruegge ];
+    doc = ./tandoor-recipes.md;
+  };
 
   options.services.tandoor-recipes = {
     enable = lib.mkOption {
@@ -101,6 +106,10 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    warnings = lib.mkIf (!useNewMediaRoot && !(cfg.extraConfig ? MEDIA_ROOT)) [
+      "`services.tandoor-recipes.extraConfig.MEDIA_ROOT` is unset. This is considered insecure for `system.stateVersion` < 26.05. See https://nixos.org/manual/nixos/unstable/#module-services-tandoor-recipes-migrating-media for migration instructions."
+    ];
+
     users.users = lib.mkIf (cfg.user == "tandoor_recipes") {
       tandoor_recipes = {
         inherit (cfg) group;
@@ -126,8 +135,11 @@ in
 
         User = cfg.user;
         Group = cfg.group;
-        StateDirectory = "tandoor-recipes";
-        WorkingDirectory = env.MEDIA_ROOT;
+        StateDirectory = [
+          "tandoor-recipes"
+        ]
+        ++ lib.optional (env.MEDIA_ROOT == "/var/lib/tandoor-recipes/media") "tandoor-recipes/media";
+        WorkingDirectory = stateDir;
         RuntimeDirectory = "tandoor-recipes";
 
         BindReadOnlyPaths = [
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0cc6942f10db..5a327d32c4e3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1552,6 +1552,7 @@ in
   szurubooru = handleTest ./szurubooru.nix { };
   taler = handleTest ./taler { };
   tandoor-recipes = runTest ./tandoor-recipes.nix;
+  tandoor-recipes-media = runTest ./tandoor-recipes-media.nix;
   tandoor-recipes-script-name = runTest ./tandoor-recipes-script-name.nix;
   tang = runTest ./tang.nix;
   taskchampion-sync-server = runTest ./taskchampion-sync-server.nix;
diff --git a/nixos/tests/tandoor-recipes-media.nix b/nixos/tests/tandoor-recipes-media.nix
new file mode 100644
index 000000000000..9384c9765efa
--- /dev/null
+++ b/nixos/tests/tandoor-recipes-media.nix
@@ -0,0 +1,91 @@
+{ ... }:
+{
+  name = "tandoor-recipes-media";
+
+  nodes.machine = {
+    services.tandoor-recipes = {
+      enable = true;
+      # This setting is not recommended, but it's an easy way serve the media
+      # folder in this test.
+      extraConfig = {
+        GUNICORN_MEDIA = true;
+      };
+    };
+
+    specialisation.oldVersion.configuration = {
+      system.stateVersion = "25.11";
+      services.tandoor-recipes = {
+        enable = true;
+        extraConfig = {
+          GUNICORN_MEDIA = true;
+          # Explicitly set insecure value (skips warning)
+          MEDIA_ROOT = "/var/lib/tandoor-recipes";
+        };
+      };
+    };
+
+    specialisation.oldVersionOverrideMedia.configuration = {
+      system.stateVersion = "25.11";
+      services.tandoor-recipes = {
+        enable = true;
+        extraConfig = {
+          GUNICORN_MEDIA = true;
+          MEDIA_ROOT = "/var/lib/tandoor-recipes/media";
+        };
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      specBase = "${nodes.machine.system.build.toplevel}/specialisation";
+      oldVersion = "${specBase}/oldVersion";
+      oldVersionOverrideMedia = "${specBase}/oldVersionOverrideMedia";
+    in
+    # python
+    ''
+      def wait_for_tandoor():
+        machine.wait_for_unit("tandoor-recipes.service")
+        machine.wait_for_open_port(8080)
+
+
+      def stop_and_rm():
+        machine.systemctl("stop tandoor-recipes")
+        machine.succeed("rm -r /var/lib/tandoor-recipes")
+
+
+      db_path = "http://localhost:8080/media/db.sqlite3"
+
+
+      # The media folder shouldn't contain the database. Subsequently it
+      # should **not** get served, resulting in a 404. Previously the
+      # database was located in the media folder. Therefore serving the media
+      # folder would expose the database. See #338339.
+      wait_for_tandoor()
+      machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 404 Not Found\"")
+
+
+      # Switch to NixOS 24.11 to check if the setup still functions the same
+      # as before.
+      stop_and_rm()
+      machine.succeed("${oldVersion}/bin/switch-to-configuration test")
+
+      # With the old setup the media folder should contain the database.
+      # Subsequently it should get served, resulting in a 200.
+      wait_for_tandoor()
+      machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 200 OK\"")
+
+
+      # Switch to NixOS 24.11 with the MEDIA_ROOT already set to
+      # /var/lib/tandoor-recipes/media.
+      stop_and_rm()
+      machine.succeed("${oldVersionOverrideMedia}/bin/switch-to-configuration test")
+
+      # With MEDIA_ROOT being set to /var/lib/tandoor-recipes/media the media
+      # folder shouldn't contain the database. Subsequently it should **not**
+      # get served, resulting in a 404.
+      wait_for_tandoor()
+      machine.succeed(f"curl --head {db_path} | grep \"HTTP/1.1 404 Not Found\"")
+    '';
+}
diff --git a/pkgs/by-name/ta/tandoor-recipes/package.nix b/pkgs/by-name/ta/tandoor-recipes/package.nix
index c3a27f4816df..c04940c22f52 100644
--- a/pkgs/by-name/ta/tandoor-recipes/package.nix
+++ b/pkgs/by-name/ta/tandoor-recipes/package.nix
@@ -166,7 +166,7 @@ python.pkgs.buildPythonPackage {
     updateScript = ./update.sh;
 
     tests = {
-      inherit (nixosTests) tandoor-recipes tandoor-recipes-script-name;
+      inherit (nixosTests) tandoor-recipes tandoor-recipes-script-name tandoor-recipes-media;
     };
   };
 
