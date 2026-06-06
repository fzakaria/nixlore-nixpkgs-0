From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nspawn-container: add `virtualisation.writableStore`
Date: Sat, 06 Jun 2026 07:32:22 +0000
Message-ID: <528685.patch.66dfa020d323@nixpkgs.nixlore.dev>
In-Reply-To: <528685@nixpkgs.nixlore.dev>
References: <528685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528685/commits/66dfa020d3236c5886b26c05c79af0cc87ddaa9f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default the container shares the host `/nix/store` read-only, which is
efficient but prevents pushing new paths into a running container (e.g.
via `nix-copy-closure --to` during a deployment). Add an opt-in
`virtualisation.writableStore` that, when enabled, stages a per-container
writable store: the launcher bind-mounts each host store entry in the
container's boot closure into a writable backing directory as a real path,
then binds that over `/nix/store`.
New paths land alongside the bind-mounts in the writable backing.

The option defaults to `false`, preserving the existing read-only bind.

Assisted-by: Claude:claude-opus-4-8

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../writing-nixos-tests.section.md            | 16 ++++----
 .../nspawn-container/default.nix              | 39 +++++++++++++++++--
 nixos/tests/all-tests.nix                     |  1 +
 .../nspawn-writable-store.nix                 | 37 ++++++++++++++++++
 4 files changed, 82 insertions(+), 11 deletions(-)
 create mode 100644 nixos/tests/nixos-test-driver/nspawn-writable-store.nix

diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
index 8296b4904d3a..b69de80116ef 100644
--- a/nixos/doc/manual/development/writing-nixos-tests.section.md
+++ b/nixos/doc/manual/development/writing-nixos-tests.section.md
@@ -165,6 +165,14 @@ machines in a NixOS test, whether they are virtual machines or containers:
     [`nat.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/nat.nix)
     for an example.
 
+`virtualisation.writableStore`
+
+:   By default, the Nix store in the test is not writable. If you enable
+    this option, a writable union file system is mounted on top of the
+    Nix store to make it appear writable. This is necessary for tests
+    that run Nix operations that modify the store. The QEMU test driver
+    uses `overlayfs` for this; the nspawn test driver uses bind mounts.
+
 #### Configuring `systemd-nspawn` containers {#ssec-nixos-test-nspawn-containers}
 
 Some options are specific to `systemd-nspawn` containers:
@@ -193,14 +201,6 @@ Some options are specific to QEMU virtual machines:
 
 :   The memory of the VM in MiB (1024×1024 bytes).
 
-
-`virtualisation.writableStore`
-
-:   By default, the Nix store in the VM is not writable. If you enable
-    this option, a writable union file system is mounted on top of the
-    Nix store to make it appear writable. This is necessary for tests
-    that run Nix operations that modify the store.
-
 For more options, see the module
 [`qemu-vm.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/qemu-vm.nix).
 
diff --git a/nixos/modules/virtualisation/nspawn-container/default.nix b/nixos/modules/virtualisation/nspawn-container/default.nix
index e1fdab1a6f1c..cc3be00471fd 100644
--- a/nixos/modules/virtualisation/nspawn-container/default.nix
+++ b/nixos/modules/virtualisation/nspawn-container/default.nix
@@ -63,6 +63,18 @@ in
       };
 
     };
+
+    virtualisation.writableStore = lib.mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Makes the container's `/nix/store` writable so new paths can be pushed
+        into the running container, e.g. by `nix-copy-closure --to`. Less
+        efficient than the read-only default. Unlike the overlay-based VM store
+        (`qemu-vm.nix`), store paths already in the container's closure cannot
+        be modified; only new paths can be added.
+      '';
+    };
   };
 
   config = {
@@ -113,8 +125,11 @@ in
     virtualisation.systemd-nspawn.options = [
       "--private-network"
       "--machine=${config.system.name}"
-      "--bind-ro=/nix/store:/nix/store"
-
+    ]
+    # With a writable store the wrapper below binds a per-container store
+    # clone over `/nix/store`, so drop the read-only host-store bind here.
+    ++ lib.optional (!cfg.writableStore) "--bind-ro=/nix/store:/nix/store"
+    ++ [
       # systemd-nspawn does some cleverness to mount a procfs and sysfs in an
       # unprivileged container, see
       # <https://github.com/systemd/systemd/blob/v258.2/src/nspawn/nspawn.c#L4341-L4349>.
@@ -146,9 +161,27 @@ in
           init = "${config.system.build.toplevel}/init";
           cmdline-json = builtins.toJSON cfg.cmdline;
         };
+
+        # store paths to bind into the writable store
+        closure = pkgs.closureInfo {
+          rootPaths = [ config.system.build.toplevel ];
+        };
+
+        # binds: writable store + read-only `closure` paths (only known at run-time)
+        stageWritableStore = ''
+          : "''${RUN_NSPAWN_STORE_DIR:=$PWD/${config.system.name}-store}"
+          ${pkgs.coreutils}/bin/mkdir -p "$RUN_NSPAWN_STORE_DIR"
+          while IFS= read -r entry; do
+            set -- "--bind=$entry:/nix/store/''${entry##*/}" "$@"
+          done < ${closure}/store-paths
+          set -- "--bind=$RUN_NSPAWN_STORE_DIR:/nix/store" "$@"
+        '';
       in
       pkgs.writers.writeDashBin "run-${config.system.name}-nspawn" ''
-        exec ${lib.getExe run-nspawn} ${commandLineOptions} ${lib.escapeShellArgs config.virtualisation.systemd-nspawn.options} "$@"
+        set -eu
+        ${lib.optionalString cfg.writableStore stageWritableStore}
+        exec ${lib.getExe run-nspawn} ${commandLineOptions} \
+          ${lib.escapeShellArgs config.virtualisation.systemd-nspawn.options} "$@"
       '';
   };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index f76f15b9eb41..5e8a76fc075a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -152,6 +152,7 @@ in
     ssh-backdoor = runTestOn [ "x86_64-linux" ] ./nixos-test-driver/ssh-backdoor.nix;
     console-log = runTest ./nixos-test-driver/console-log.nix;
     containers = runTest ./nixos-test-driver/containers.nix;
+    nspawn-writable-store = runTest ./nixos-test-driver/nspawn-writable-store.nix;
     skip-typecheck = runTest ./nixos-test-driver/skip-typecheck.nix;
     driver-timeout =
       pkgs.runCommand "ensure-timeout-induced-failure"
diff --git a/nixos/tests/nixos-test-driver/nspawn-writable-store.nix b/nixos/tests/nixos-test-driver/nspawn-writable-store.nix
new file mode 100644
index 000000000000..b30fc6cdc8cf
--- /dev/null
+++ b/nixos/tests/nixos-test-driver/nspawn-writable-store.nix
@@ -0,0 +1,37 @@
+{ lib, ... }:
+{
+  name = "nspawn-writable-store";
+
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  containers = {
+    writable = {
+      virtualisation.writableStore = true;
+    };
+
+    readonly = {
+      virtualisation.writableStore = false;
+    };
+  };
+
+  testScript = ''
+    build_derivation = """
+      nix-build --option substitute false -E 'derivation {
+        name = "t";
+        builder = "/bin/sh";
+        args = ["-c" "echo something > $out"];
+        system = builtins.currentSystem;
+        preferLocalBuild = true;
+      }'
+    """
+
+    writable.start()
+    readonly.start()
+
+    with subtest("Nix store is writable"):
+      writable.succeed(build_derivation)
+
+    with subtest("Nix store is read only"):
+      readonly.fail(build_derivation)
+  '';
+}
