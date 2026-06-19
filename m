From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/nspawn: complete switch-to-configuration activation in the test sandbox
Date: Fri, 19 Jun 2026 21:43:09 +0000
Message-ID: <533439.patch.692ed3eced94@nixpkgs.nixlore.dev>
In-Reply-To: <533439@nixpkgs.nixlore.dev>
References: <533439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533439/commits/692ed3eced94a7a6aa421466533dda02273fd746
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In tests run in nspawn, activation runs in an unprivileged build sandbox, so
`switch-to-configuration` exits `status 4/NOPERMISSION`:
two activation services hit operations the sandbox's user namespace forbids.

  * `suid-sgid-wrappers.service` runs `setcap` / `chmod u+s` on the
    wrappers; the container's "root" is a mapped uid with no real
    privilege, so the kernel refuses `S_ISUID` and `setcap` returns
    `Operation not supported`.
  * `resolvconf.service` runs `setfacl /run/resolvconf`; the tmpfs
    backing the container `/run` is effectively `noacl`, so it returns
    ENOTSUP.

Gate these skips on a new test-only `boot.sandboxedActivation` flag.

The wrapper's runtime `getxattr("security.capability")` still runs and now
returns ENOTSUP/ENOSYS on the sandbox tmpfs; warn before continuing for
transparency about this reduced fidelity.

Fidelity tradeoff: under the sandbox the wrappers are non-setuid and cap-less.
Tests needing real privilege escalation (setuid, file capabilities, ACLs) must
use QEMU.

Assisted-by: Claude:claude-opus-4-8

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../writing-nixos-tests.section.md            |  7 +++
 nixos/lib/testing/nodes.nix                   |  6 ++
 nixos/modules/config/resolvconf.nix           | 17 ++++--
 nixos/modules/profiles/nix-builder-vm.nix     |  4 ++
 nixos/modules/security/wrappers/default.nix   | 25 +++++++--
 nixos/modules/security/wrappers/wrapper.c     |  9 +++
 .../virtualisation/nixos-containers.nix       | 19 +++++++
 nixos/tests/nspawn-activation.nix             | 55 ++++++++-----------
 8 files changed, 100 insertions(+), 42 deletions(-)

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index c43f6bb34299..407e3df3fe22 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -185,6 +185,13 @@ Use the Nix option
 and/or the module [`programs.nix-required-mounts`](#opt-programs.nix-required-mounts.enable) on the host
 to add additional paths to the sandbox.
 
+Activating a deployment (running `switch-to-configuration`) and switching into a
+`specialisation` work in tests run in nspawn as well. However, activation runs
+in an unprivileged build sandbox, so root-only operations are skipped: the
+`security.wrappers` it creates are non-setuid and cap-less, and no ACLs are set.
+Tests that assert *real* privilege escalation -- `setuid` binaries, `sudo`,
+file capabilities, or ACLs -- must use the QEMU driver.
+
 #### Configuring QEMU virtual machines {#ssec-nixos-test-qemu-vms}
 
 Some options are specific to QEMU virtual machines:
diff --git a/nixos/lib/testing/nodes.nix b/nixos/lib/testing/nodes.nix
index f83f268c88b3..557741019c6f 100644
--- a/nixos/lib/testing/nodes.nix
+++ b/nixos/lib/testing/nodes.nix
@@ -91,6 +91,12 @@ let
       {
         key = "base-nspawn";
 
+        # Activation runs in an unprivileged build sandbox here, so let
+        # switch-to-configuration skip root-only ops (setcap, setuid, setfacl)
+        # and run to completion. The resulting wrappers are non-setuid/cap-less;
+        # tests needing real privilege escalation must use the QEMU driver.
+        boot.sandboxedActivation = true;
+
         # PAM requires setuid and doesn't work in the build sandbox.
         # https://github.com/NixOS/nix/blob/959c244a1265f4048390f3ad21679219d7b27a99/src/libstore/unix/build/linux-derivation-builder.cc#L63
         services.openssh.settings.UsePAM = false;
diff --git a/nixos/modules/config/resolvconf.nix b/nixos/modules/config/resolvconf.nix
index 6b8a34f1a029..727f63726b69 100644
--- a/nixos/modules/config/resolvconf.nix
+++ b/nixos/modules/config/resolvconf.nix
@@ -200,11 +200,18 @@ in
           ${lib.getExe cfg.package} -u
           chgrp resolvconf ${lib.escapeShellArgs cfg.subscriberFiles}
           chmod g=u ${lib.escapeShellArgs cfg.subscriberFiles}
-          ${lib.getExe' pkgs.acl "setfacl"} -R \
-            -m group:resolvconf:rwx \
-            -m default:group:resolvconf:rwx \
-            /run/resolvconf
-        '';
+        ''
+        + (
+          if config.boot.sandboxedActivation then
+            ''echo "warning: skipping setfacl in resolvconf for unprivileged build sandbox" >&2''
+          else
+            ''
+              ${lib.getExe' pkgs.acl "setfacl"} -R \
+                -m group:resolvconf:rwx \
+                -m default:group:resolvconf:rwx \
+                /run/resolvconf
+            ''
+        );
       };
 
     })
diff --git a/nixos/modules/profiles/nix-builder-vm.nix b/nixos/modules/profiles/nix-builder-vm.nix
index f52b54eb52f8..9609b983889e 100644
--- a/nixos/modules/profiles/nix-builder-vm.nix
+++ b/nixos/modules/profiles/nix-builder-vm.nix
@@ -44,6 +44,10 @@ in
         default = false;
         internal = true;
       };
+      options.boot.sandboxedActivation = lib.mkOption {
+        default = false;
+        internal = true;
+      };
     }
   ];
 
diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 52a2711e9dff..1063036f2195 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -137,10 +137,17 @@ let
       chmod 0000 "$wrapperDir/${program}"
       chown ${owner}:${group} "$wrapperDir/${program}"
 
-      # Set desired capabilities on the file plus cap_setpcap so
-      # the wrapper program can elevate the capabilities set on
-      # its file into the Ambient set.
-      ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" "$wrapperDir/${program}"
+      ${
+        if config.boot.sandboxedActivation then
+          ''echo "warning: skipping setcap on ${program}: unprivileged build sandbox; wrapper will be cap-less" >&2''
+        else
+          ''
+            # Set desired capabilities on the file plus cap_setpcap so
+            # the wrapper program can elevate the capabilities set on
+            # its file into the Ambient set.
+            ${pkgs.libcap.out}/bin/setcap "cap_setpcap,${capabilities}" "$wrapperDir/${program}"
+          ''
+      }
 
       # Set the executable bit
       chmod ${permissions} "$wrapperDir/${program}"
@@ -165,7 +172,15 @@ let
       chmod 0000 "$wrapperDir/${program}"
       chown ${owner}:${group} "$wrapperDir/${program}"
 
-      chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" "$wrapperDir/${program}"
+      ${
+        if config.boot.sandboxedActivation then
+          ''
+            echo "warning: skipping S_ISUID/S_ISGID on ${program}: unprivileged build sandbox; wrapper will lack `setuid`" >&2
+            chmod "${permissions}" "$wrapperDir/${program}"
+          ''
+        else
+          ''chmod "u${if setuid then "+" else "-"}s,g${if setgid then "+" else "-"}s,${permissions}" "$wrapperDir/${program}"''
+      }
     '';
 
   mkWrappedPrograms = map (
diff --git a/nixos/modules/security/wrappers/wrapper.c b/nixos/modules/security/wrappers/wrapper.c
index 6d0be0879440..ea8014b50247 100644
--- a/nixos/modules/security/wrappers/wrapper.c
+++ b/nixos/modules/security/wrappers/wrapper.c
@@ -75,6 +75,15 @@ static int make_caps_ambient(const char *self_path) {
             // no capabilities set
             return 0;
         }
+        if (errno == ENOTSUP || errno == ENOSYS) {
+            // The filesystem does not support the `security.capability`
+            // xattr -- e.g. the noacl tmpfs of an unprivileged build sandbox,
+            // where the wrapper is deliberately built cap-less. Warn rather
+            // than abort, so the reduced-fidelity environment is never silent.
+            fprintf(stderr, "warning: cannot read capabilities for %s (%s); "
+                    "assuming none are set\n", self_path, strerror(errno));
+            return 0;
+        }
         fprintf(stderr, "cannot get capabilities for %s: %s", self_path, strerror(errno));
         return 1;
     }
diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index dd9177a5bd21..534ae8eabf5e 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -563,6 +563,25 @@ in
       '';
     };
 
+    boot.sandboxedActivation = mkOption {
+      type = types.bool;
+      default = false;
+      internal = true;
+      description = ''
+        Whether activation runs in an unprivileged build sandbox (as it does
+        in tests run in nspawn). When set, `switch-to-configuration`
+        skips operations that require real root -- `setcap`, `S_ISUID`/`S_ISGID`,
+        and `setfacl` -- so activation can run to completion, at the cost of
+        reduced fidelity: the resulting wrappers are non-setuid and cap-less.
+        Each skipped operation emits a warning to stderr, so the divergence is
+        visible in the activation log.
+
+        This is not set for real nspawn deployments, which keep full privileges.
+        Tests asserting real privilege escalation (setuid, file capabilities,
+        ACLs) must use the QEMU driver.
+      '';
+    };
+
     boot.enableContainers = mkOption {
       type = types.bool;
       default = config.containers != { };
diff --git a/nixos/tests/nspawn-activation.nix b/nixos/tests/nspawn-activation.nix
index a8eef21d4084..57faca7fc830 100644
--- a/nixos/tests/nspawn-activation.nix
+++ b/nixos/tests/nspawn-activation.nix
@@ -1,39 +1,21 @@
-# Regression test for an nspawn-only `switch-to-configuration` activation
-# failure.
+# Regression test for `switch-to-configuration` activation in tests run in
+# nspawn: activation completion + non-privileged invariants.
 #
-# Trigger
-# -------
-# Inside an unprivileged systemd-nspawn test container (the NixOS test nspawn
-# backend, nixpkgs #478109: `--keep-unit --register=no --private-users=no`, run
-# inside the Nix build sandbox's user namespace), a real
-# `switch-to-configuration test` exits `status 4/NOPERMISSION` because two
-# activation services hit privileged operations the sandbox forbids, even with
-# the bus and routes healthy:
+# In tests run in nspawn, activation runs in an unprivileged build sandbox
+# (`boot.sandboxedActivation = true`), so `switch-to-configuration`
+# skips a few root-only operations it would otherwise perform:
 #
-#   * `suid-sgid-wrappers.service` runs `setcap` / `chmod u+s` on the wrappers;
-#     the container's "root" is a mapped uid with no real privilege, so the
-#     kernel refuses `S_ISUID` (`chmod u+s` -> `Operation not permitted`) and
-#     `setcap` returns `Operation not supported`.
-#   * `resolvconf.service` runs `setfacl /run/resolvconf`; the tmpfs backing the
-#     container `/run` is effectively `noacl`, so it returns `ENOTSUP`.
+#   * `suid-sgid-wrappers.service` would run `setcap` / `chmod u+s` -- the
+#     mapped-uid root can't set capabilities or `S_ISUID`.
+#   * `resolvconf.service` would run `setfacl /run/resolvconf` -- the noacl
+#     `/run` tmpfs returns ENOTSUP.
 #
-# A build-time skip of those ops (keyed on `boot.isNspawnContainer`) lets
-# activation finish, but then leaves a wrapper that aborts at *invocation*: the
-# runtime security-wrapper queries its own `security.capability` xattr via
-# `getxattr("/proc/self/exe", ...)` and fails with `Not supported` on the same
-# noxattr store. The fix treats that `ENOTSUP`/`ENOSYS` exactly like the
-# existing `ENODATA` "none set" path.
+# This declares a setuid wrapper and resolvconf, then asserts a real
+# `switch-to-configuration test` exits 0 and the wrapper can be invoked.
 #
-# What this test asserts
-# ----------------------
-# Boot one nspawn container that declares a setuid wrapper and enables
-# resolvconf, then run the booted system's own `switch-to-configuration test`
-# once and assert it exits 0 -- and that the resulting setuid wrapper can still
-# be *invoked* (exercises the runtime `wrapper.c` getxattr path). RED before the
-# fix (activation exits 4, or the wrapper aborts on invocation), GREEN with it.
-# This is **nspawn-specific**: a QEMU VM has its own kernel and runs outside the
-# build sandbox's privilege constraints, so the identical activation succeeds
-# there.
+# It also asserts the fidelity gap directly: the wrapper is non-setuid and
+# cap-less here, so a test that needs real privilege escalation (setuid,
+# `sudo`, file capabilities, ACLs) must use the QEMU driver, not nspawn.
 { ... }:
 {
   name = "nspawn-activation";
@@ -43,6 +25,9 @@
     {
       system.switch.enable = true;
 
+      # `getcap`, to assert the wrapper is cap-less under the sandbox.
+      environment.systemPackages = [ pkgs.libcap.out ];
+
       # A setuid wrapper: its activation runs `chmod u+s` + `setcap`, the ops
       # that fail under the sandboxed-container user namespace.
       security.wrappers.test-wrapper = {
@@ -84,5 +69,11 @@
       # The wrapper exists, is executable, and can be invoked.
       machine.succeed("test -x /run/wrappers/bin/test-wrapper")
       machine.succeed("/run/wrappers/bin/test-wrapper")
+
+      # Fidelity limit: under the sandbox the wrapper is non-setuid and
+      # cap-less. Asserting this keeps the test from being a false success --
+      # real privilege escalation is out of scope here, use the QEMU driver.
+      machine.succeed("! test -u /run/wrappers/bin/test-wrapper")
+      machine.succeed("! getcap /run/wrappers/bin/test-wrapper | grep -q cap_")
     '';
 }
