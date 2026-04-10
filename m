From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/userborn: manage /etc/sub{u,g}id
Date: Fri, 10 Apr 2026 13:04:51 +0000
Message-ID: <508608.patch.e0d32272adf7@nixpkgs.nixlore.dev>
In-Reply-To: <508608@nixpkgs.nixlore.dev>
References: <508608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508608/commits/e0d32272adf7334658d19f65e33067a40334c3e1
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wire users.users.<name>.{autoSubUidGidRange,subUidRanges,subGidRanges}
into userborn, which allocates and writes the subid files.

The userborn-import-legacy service seeds the subid files from
/var/lib/nixos/auto-subuid-map so that existing auto allocations
survive the migration to userborn.
---
 .../manual/release-notes/rl-2611.section.md   |   2 +-
 nixos/modules/services/system/userborn.nix    |  69 ++++++++-
 nixos/tests/all-tests.nix                     |   3 +
 nixos/tests/userborn-subids-immutable-etc.nix | 111 ++++++++++++++
 nixos/tests/userborn-subids-mutable-etc.nix   |  61 ++++++++
 nixos/tests/userborn-subids.nix               | 137 ++++++++++++++++++
 pkgs/by-name/us/userborn/package.nix          |   3 +
 7 files changed, 380 insertions(+), 6 deletions(-)
 create mode 100644 nixos/tests/userborn-subids-immutable-etc.nix
 create mode 100644 nixos/tests/userborn-subids-mutable-etc.nix
 create mode 100644 nixos/tests/userborn-subids.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index fafd7c8af491..a533293f18ec 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -235,7 +235,7 @@
 
 - `services.gitlab.registry` now uses PostgreSQL as database storage for new installations and supports old installations that use the filesystem as metadata storage. It creates the required PostgreSQL database and user. Users can manually migrate their filesystem based metadata storage. See [GitLab Container Registry Migration to database metadata store](#module-services-gitlab-registry-database-migration).
 
-- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
+- Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
 
 - The `newuidmap` and `newgidmap` security wrappers are now installed with `cap_setuid`/`cap_setgid` file capabilities instead of the setuid-root bit, matching shadow's `--with-fcaps` install mode and other major distributions. Rootless containers (podman, docker-rootless, unprivileged user namespaces) are unaffected. The only behavioural change is that mapping host uid 0 via `/etc/subuid` (which NixOS never configures by default) additionally requires `cap_setfcap`; users who explicitly grant uid 0 in a subuid range can restore the previous behaviour with `security.wrappers.newuidmap.capabilities = lib.mkForce "cap_setuid,cap_setfcap+ep";`.
 
diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 515a664ccd4d..74ea7ea3c79b 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -31,6 +31,15 @@ let
         ;
       isNormal = opts.isNormalUser;
       shell = utils.toShellPath opts.shell;
+      autoSubIdRange = opts.autoSubUidGidRange;
+      subUidRanges = map (r: {
+        start = r.startUid;
+        inherit (r) count;
+      }) opts.subUidRanges;
+      subGidRanges = map (r: {
+        start = r.startGid;
+        inherit (r) count;
+      }) opts.subGidRanges;
     }) (lib.filterAttrs (_: u: u.enable) config.users.users);
   };
 
@@ -47,12 +56,19 @@ let
   previousConfigPath = "/var/lib/userborn/previous-userborn.json";
 
   immutableEtc = config.system.etc.overlay.enable && !config.system.etc.overlay.mutable;
+  # The files live outside /etc and need to be linked or bind-mounted there.
+  filesOutsideEtc = !cfg.static && cfg.passwordFilesLocation != "/etc";
   # The filenames created by userborn.
   passwordFiles = [
     "group"
     "passwd"
     "shadow"
   ];
+  # newuidmap opens these with O_NOFOLLOW, no symlinks in /etc.
+  subIdFiles = [
+    "subuid"
+    "subgid"
+  ];
 
 in
 {
@@ -93,6 +109,9 @@ in
         write the files directly to `/etc`.
 
         However this can also serve other use cases, e.g. when `/etc` is on a `tmpfs`.
+
+        The subid files are an exception: `newuidmap` rejects symlinks, so
+        they are bind-mounted into `/etc` instead of being symlinked.
       '';
     };
 
@@ -228,13 +247,16 @@ in
 
             # Make the source files writable before executing userborn.
             (lib.mkIf (!userCfg.mutableUsers) (
-              lib.map (file: "-${pkgs.util-linux}/bin/umount ${cfg.passwordFilesLocation}/${file}") passwordFiles
+              lib.map (file: "-${pkgs.util-linux}/bin/umount ${cfg.passwordFilesLocation}/${file}") (
+                passwordFiles ++ subIdFiles
+              )
             ))
           ];
 
           ExecStartPost =
             if userCfg.mutableUsers then
-              # Store the config somewhere for the next invocation
+              # Store the config so the next run can tell declarative changes
+              # from manual edits (see USERBORN_PREVIOUS_CONFIG).
               [
                 "${pkgs.coreutils}/bin/ln -sf ${userbornConfigJson} ${previousConfigPath}"
               ]
@@ -243,9 +265,33 @@ in
               (lib.map (
                 file:
                 "${pkgs.util-linux}/bin/mount --bind -o ro ${cfg.passwordFilesLocation}/${file} ${cfg.passwordFilesLocation}/${file}"
-              ) passwordFiles);
+              ) (passwordFiles ++ subIdFiles));
         };
       };
+
+      # Bind-mount the subid files into /etc when they live elsewhere,
+      # newuidmap rejects symlinks.
+      mounts = lib.mkIf filesOutsideEtc (
+        map (file: {
+          what = "${cfg.passwordFilesLocation}/${file}";
+          where = "/etc/${file}";
+          type = "none";
+          options = "bind";
+          after = [ "userborn.service" ];
+          requires = [ "userborn.service" ];
+          wantedBy = [ "sysinit.target" ];
+          requiredBy = [ "sysinit-reactivation.target" ];
+          before = [
+            "sysinit.target"
+            "sysinit-reactivation.target"
+            "shutdown.target"
+          ];
+          conflicts = [ "shutdown.target" ];
+          # Re-mount after userborn's atomic rename replaces the inode.
+          restartTriggers = [ userbornConfigJson ];
+          unitConfig.DefaultDependencies = false;
+        }) subIdFiles
+      );
     };
 
     environment.etc = lib.mkMerge [
@@ -258,11 +304,11 @@ in
               source = "${userbornStaticFiles}/${file}";
               mode = if file == "shadow" then "0000" else "0644";
             }
-          ) passwordFiles
+          ) (passwordFiles ++ subIdFiles)
         )
       ))
 
-      (lib.mkIf (!cfg.static && cfg.passwordFilesLocation != "/etc") (
+      (lib.mkIf filesOutsideEtc (
         # Statically create the symlinks to passwordFilesLocation when they're not
         # inside /etc because we will not be able to do it at runtime in case of a
         # (non-static) immutable /etc!
@@ -276,6 +322,19 @@ in
           ) passwordFiles
         )
       ))
+
+      (lib.mkIf filesOutsideEtc (
+        # Placeholder mount points for the subid bind mounts.
+        lib.listToAttrs (
+          lib.map (
+            file:
+            lib.nameValuePair file {
+              text = "";
+              mode = "0644";
+            }
+          ) subIdFiles
+        )
+      ))
     ];
   };
 
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..fcfb935acb86 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1847,6 +1847,9 @@ in
   userborn-mutable-etc = runTest ./userborn-mutable-etc.nix;
   userborn-mutable-users = runTest ./userborn-mutable-users.nix;
   userborn-static = runTest ./userborn-static.nix;
+  userborn-subids = runTest ./userborn-subids.nix;
+  userborn-subids-immutable-etc = runTest ./userborn-subids-immutable-etc.nix;
+  userborn-subids-mutable-etc = runTest ./userborn-subids-mutable-etc.nix;
   ustreamer = runTest ./ustreamer.nix;
   utils = pkgs.callPackage ./utils { inherit runTest; };
   utmp = runTest ./utmp.nix;
diff --git a/nixos/tests/userborn-subids-immutable-etc.nix b/nixos/tests/userborn-subids-immutable-etc.nix
new file mode 100644
index 000000000000..9706271d21e8
--- /dev/null
+++ b/nixos/tests/userborn-subids-immutable-etc.nix
@@ -0,0 +1,111 @@
+{ lib, pkgs, ... }:
+
+# Immutable /etc, subid files written to passwordFilesLocation and exposed
+# in /etc via systemd bind mount units over build-time placeholders.
+
+let
+  common = {
+    services.userborn.enable = true;
+    boot.initrd.systemd.enable = true;
+    networking.useNetworkd = true;
+    system.etc.overlay = {
+      enable = true;
+      mutable = false;
+    };
+  };
+  users = {
+    # Auto allocation at runtime, must work on an immutable /etc.
+    alice.isNormalUser = true;
+
+    explicit = {
+      isNormalUser = true;
+      subUidRanges = [
+        {
+          startUid = 700000;
+          count = 65536;
+        }
+      ];
+      subGidRanges = [
+        {
+          startGid = 700000;
+          count = 65536;
+        }
+      ];
+    };
+  };
+in
+{
+  name = "userborn-subids-immutable-etc";
+
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  nodes.machine =
+    { ... }:
+    {
+      imports = [ common ];
+
+      users.users = users;
+
+      specialisation.with-bob = {
+        inheritParentConfig = false;
+        configuration = {
+          nixpkgs = { inherit pkgs; };
+          imports = [ common ];
+          users.users = users // {
+            bob.isNormalUser = true;
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("userborn.service")
+
+    def parse(path):
+        out = {}
+        for line in machine.succeed(f"cat {path}").splitlines():
+            name, start, count = line.split(":")
+            out.setdefault(name, []).append((int(start), int(count)))
+        return out
+
+    with subtest("/etc/subuid is a bind mount backed by passwordFilesLocation"):
+        assert machine.succeed("stat -c '%F' /etc/subuid").strip() == "regular file"
+        machine.succeed("mountpoint -q /etc/subuid")
+        machine.succeed("systemctl is-active etc-subuid.mount etc-subgid.mount")
+        a = machine.succeed("stat -c %d:%i /etc/subuid").strip()
+        b = machine.succeed("stat -c %d:%i /var/lib/nixos/subuid").strip()
+        assert a == b
+
+    subuid = parse("/etc/subuid")
+    subgid = parse("/etc/subgid")
+    with subtest("alice got an auto range and explicit's range is present"):
+        assert len(subuid["alice"]) == 1
+        assert subuid["alice"][0][1] == 65536
+        assert subuid["explicit"] == [(700000, 65536)]
+        assert subgid["explicit"] == [(700000, 65536)]
+
+    with subtest("newuidmap accepts the bind-mounted file"):
+        machine.succeed("runuser -u alice -- unshare --user --map-auto -- true")
+
+    before = machine.succeed("cat /etc/subuid")
+    machine.succeed(
+        "/run/current-system/specialisation/with-bob/bin/switch-to-configuration switch"
+    )
+
+    with subtest("bind is refreshed across activations without stacking"):
+        n = machine.succeed("grep -c ' /etc/subuid ' /proc/self/mountinfo").strip()
+        assert n == "1", f"expected 1 mount on /etc/subuid, got {n}"
+        a = machine.succeed("stat -c %d:%i /etc/subuid").strip()
+        b = machine.succeed("stat -c %d:%i /var/lib/nixos/subuid").strip()
+        assert a == b
+
+    with subtest("existing ranges survived and bob was added"):
+        after = machine.succeed("cat /etc/subuid")
+        assert "bob:" in after
+        for line in before.splitlines():
+            assert line in after
+
+    with subtest("newuidmap still works after the switch"):
+        machine.succeed("runuser -u alice -- unshare --user --map-auto -- true")
+  '';
+}
diff --git a/nixos/tests/userborn-subids-mutable-etc.nix b/nixos/tests/userborn-subids-mutable-etc.nix
new file mode 100644
index 000000000000..a8d3cff3fecd
--- /dev/null
+++ b/nixos/tests/userborn-subids-mutable-etc.nix
@@ -0,0 +1,61 @@
+{ lib, ... }:
+
+# Custom passwordFilesLocation with mutable /etc, subid files exposed via
+# systemd bind mount units.
+
+{
+  name = "userborn-subids-mutable-etc";
+
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.userborn = {
+        enable = true;
+        passwordFilesLocation = "/var/lib/nixos";
+      };
+
+      users.users.alice.isNormalUser = true;
+
+      specialisation.with-bob.configuration = {
+        users.users.bob.isNormalUser = true;
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("userborn.service")
+
+    with subtest("/etc/subuid is a regular file backed by passwordFilesLocation"):
+        assert machine.succeed("stat -c '%F' /etc/subuid").strip() == "regular file"
+        machine.succeed("mountpoint -q /etc/subuid")
+        machine.succeed("systemctl is-active etc-subuid.mount etc-subgid.mount")
+        a = machine.succeed("stat -c %d:%i /etc/subuid").strip()
+        b = machine.succeed("stat -c %d:%i /var/lib/nixos/subuid").strip()
+        assert a == b
+
+    with subtest("newuidmap accepts the bind-mounted file"):
+        machine.succeed("runuser -u alice -- unshare --user --map-auto -- true")
+
+    before = machine.succeed("cat /etc/subuid")
+    machine.succeed(
+        "/run/current-system/specialisation/with-bob/bin/switch-to-configuration switch"
+    )
+
+    with subtest("bind is refreshed across activations without stacking"):
+        n = machine.succeed("grep -c ' /etc/subuid ' /proc/self/mountinfo").strip()
+        assert n == "1", f"expected 1 mount on /etc/subuid, got {n}"
+        a = machine.succeed("stat -c %d:%i /etc/subuid").strip()
+        b = machine.succeed("stat -c %d:%i /var/lib/nixos/subuid").strip()
+        assert a == b
+
+    with subtest("alice's range survived and bob was added"):
+        after = machine.succeed("cat /etc/subuid")
+        assert "alice:" in after and "bob:" in after
+        for line in before.splitlines():
+            assert line in after
+
+    with subtest("newuidmap still works after the swap"):
+        machine.succeed("runuser -u alice -- unshare --user --map-auto -- true")
+  '';
+}
diff --git a/nixos/tests/userborn-subids.nix b/nixos/tests/userborn-subids.nix
new file mode 100644
index 000000000000..ccfc92229171
--- /dev/null
+++ b/nixos/tests/userborn-subids.nix
@@ -0,0 +1,137 @@
+{ lib, pkgs, ... }:
+
+# /etc/sub{u,g}id management via userborn.
+
+{
+  name = "userborn-subids";
+
+  meta.maintainers = with lib.maintainers; [ rvdp ];
+
+  nodes.machine =
+    { ... }:
+    {
+      services.userborn.enable = true;
+
+      users.users = {
+        alice.isNormalUser = true;
+
+        explicit = {
+          isNormalUser = true;
+          subUidRanges = [
+            {
+              startUid = 700000;
+              count = 65536;
+            }
+          ];
+          subGidRanges = [
+            {
+              startGid = 700000;
+              count = 65536;
+            }
+          ];
+        };
+
+        # Huge root range like incus sets, auto allocations must avoid it.
+        root = {
+          subUidRanges = [
+            {
+              startUid = 1000000;
+              count = 1000000000;
+            }
+          ];
+          subGidRanges = [
+            {
+              startGid = 1000000;
+              count = 1000000000;
+            }
+          ];
+        };
+      };
+
+      environment.systemPackages = [ pkgs.util-linux ];
+
+      specialisation = {
+        with-bob.configuration = {
+          users.users.bob.isNormalUser = true;
+        };
+
+        # Overlaps alice's auto allocation, must fail before writing.
+        conflict.configuration = {
+          users.users.mallory = {
+            isNormalUser = true;
+            subUidRanges = [
+              {
+                startUid = 100000;
+                count = 200000;
+              }
+            ];
+          };
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("userborn.service")
+
+    def switch_to(spec):
+        machine.succeed(
+            f"/run/booted-system/specialisation/{spec}/bin/switch-to-configuration switch"
+        )
+
+    def parse(path):
+        out = {}
+        for line in machine.succeed(f"cat {path}").splitlines():
+            name, start, count = line.split(":")
+            out.setdefault(name, []).append((int(start), int(count)))
+        return out
+
+    def overlaps(a, b):
+        return a[0] < b[0] + b[1] and b[0] < a[0] + a[1]
+
+    with subtest("/etc/subuid is a plain regular file (newuidmap O_NOFOLLOW)"):
+        assert machine.succeed("stat -c '%F' /etc/subuid").strip() == "regular file"
+        assert machine.succeed("stat -c '%a' /etc/subuid").strip() == "644"
+        machine.fail("mountpoint -q /etc/subuid")
+
+    subuid = parse("/etc/subuid")
+    subgid = parse("/etc/subgid")
+
+    with subtest("explicit ranges are honoured verbatim"):
+        assert subuid["explicit"] == [(700000, 65536)]
+        assert subuid["root"] == [(1000000, 1000000000)]
+
+    with subtest("alice gets an auto range below the root range"):
+        (start, count), = subuid["alice"]
+        assert count == 65536
+        assert start >= 100000
+        assert not overlaps((start, count), (1000000, 1000000000))
+        assert subgid["alice"] == subuid["alice"]
+
+    with subtest("newuidmap accepts the file"):
+        machine.succeed(
+            "runuser -u alice -- unshare --user --map-auto -- true"
+        )
+
+    alice_before = subuid["alice"]
+    switch_to("with-bob")
+    subuid = parse("/etc/subuid")
+
+    with subtest("alice's range is preserved across generations"):
+        assert subuid["alice"] == alice_before
+
+    with subtest("bob's range does not overlap anything"):
+        (bstart, bcount), = subuid["bob"]
+        for owner, ranges in subuid.items():
+            if owner == "bob":
+                continue
+            for r in ranges:
+                assert not overlaps((bstart, bcount), r), f"bob overlaps {owner}"
+
+    with subtest("overlapping ranges fail the service"):
+        machine.fail(
+            "/run/booted-system/specialisation/conflict/bin/switch-to-configuration switch"
+        )
+        # File must be unchanged (no mallory entry written).
+        assert "mallory" not in machine.succeed("cat /etc/subuid")
+  '';
+}
diff --git a/pkgs/by-name/us/userborn/package.nix b/pkgs/by-name/us/userborn/package.nix
index f17bdc88ef9b..c321ea96e984 100644
--- a/pkgs/by-name/us/userborn/package.nix
+++ b/pkgs/by-name/us/userborn/package.nix
@@ -39,6 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
         userborn-immutable-users
         userborn-immutable-etc
         userborn-static
+        userborn-subids
+        userborn-subids-immutable-etc
+        userborn-subids-mutable-etc
         ;
     };
   };
