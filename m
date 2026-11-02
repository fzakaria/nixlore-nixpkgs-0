From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/incus: disable sandbox during channel init in containers
Date: Mon, 02 Nov 2026 19:12:57 +0000
Message-ID: <582361.patch.01ac0db79d59@nixpkgs.nixlore.dev>
In-Reply-To: <582361@nixpkgs.nixlore.dev>
References: <582361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582361/commits/01ac0db79d5971f5e9614af3b4656e3ef2a151bb
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.nesting is needed to do nix builds, but if disabled we should still initialize the container
instead of erroring
---
 .../scripts/incus/incus-container-image.nix   |   3 +
 nixos/tests/incus/incus-tests-module.nix      | 130 ++++++++++--------
 2 files changed, 72 insertions(+), 61 deletions(-)

diff --git a/nixos/maintainers/scripts/incus/incus-container-image.nix b/nixos/maintainers/scripts/incus/incus-container-image.nix
index 8007e5cad018..6603540e2f1c 100644
--- a/nixos/maintainers/scripts/incus/incus-container-image.nix
+++ b/nixos/maintainers/scripts/incus/incus-container-image.nix
@@ -3,6 +3,9 @@
 {
   imports = [ ../../../modules/virtualisation/lxc-container.nix ];
 
+  # Non-nesting containers lack the namespaces needed by the Nix build sandbox.
+  system.installer.channel.disableSandbox = lib.mkDefault true;
+
   virtualisation.lxc.templates.nix = {
     enable = true;
     target = "/etc/nixos/incus.nix";
diff --git a/nixos/tests/incus/incus-tests-module.nix b/nixos/tests/incus/incus-tests-module.nix
index 3eb00f46dd56..a9b6e8d5128a 100644
--- a/nixos/tests/incus/incus-tests-module.nix
+++ b/nixos/tests/incus/incus-tests-module.nix
@@ -136,6 +136,17 @@ in
                       } --quiet < ${jsonFormat.generate "${config.name}.json" config.incusConfig}").split(":")[1].strip()
                       server.wait_for_instance(instance_name)
 
+                ''
+                + lib.optionalString config.copyChannel ''
+                  # ensure we test this before containers enable nesting below as lxc-ci's checks are run without nesting
+                  with subtest("[${image_id}] channel initialized correctly"):
+                      server.instance_succeed(instance_name, "systemctl status nix-channel-init.service")
+                      server.instance_succeed(instance_name, "test -e /nix/var/nix/profiles/per-user/root/channels/manifest.nix")
+                      server.instance_succeed(instance_name, "test -L /nix/var/nix/profiles/per-user/root/channels/nixos")
+                      server.instance_succeed(instance_name, "nix-env --profile /nix/var/nix/profiles/per-user/root/channels --query nixos --no-name --out-path")
+                      server.instance_succeed(instance_name, "nix-env --query --available --attr-path --attr nixos.hello")
+                ''
+                + ''
                   with subtest("[${image_id}] can successfully restart"):
                       server.succeed(f"incus restart {instance_name}")
                       server.wait_for_instance(instance_name)
@@ -182,67 +193,64 @@ in
                 #
                 # container specific
                 #
-                + lib.optionalString (config.type == "container") (
-                  # python
-                  ''
-                    with subtest("[${image_id}] switch-to-configuration updates /sbin/init via installBootLoader"):
-                        # Remove /sbin/init so we can verify installBootLoader recreates it
-                        server.succeed(f"incus exec {instance_name} -- rm -f /sbin/init")
-                        server.fail(f"incus exec {instance_name} -- test -e /sbin/init")
-
-                        server.succeed(
-                            f"incus exec {instance_name} -- /run/current-system/bin/switch-to-configuration switch"
-                        )
-
-                        # Verify installBootLoader recreated /sbin/init pointing to the system's init
-                        server.succeed(f"incus exec {instance_name} -- test -x /sbin/init")
-                        target = server.succeed(f"incus exec {instance_name} -- readlink -f /sbin/init").strip()
-                        current = server.succeed(f"incus exec {instance_name} -- readlink -f /run/current-system/init").strip()
-                        assert target == current, f"/sbin/init -> {target}, expected {current}"
-
-                    # TODO troubleshoot VM hot memory resizing which was introduced in 6.12
-                    with subtest("[${image_id}] memory limits can be hotplug changed"):
-                        server.set_instance_config(instance_name, "limits.memory=512MB")
-                        # can't use lsmem since it sees the host's memory size
-                        server.wait_instance_exec_success(instance_name, "grep 'MemTotal:[[:space:]]*500000 kB' /proc/meminfo", timeout=1)
-
-                    # verify the patched container systemd generator from `pkgs.distrobuilder.generator`
-                    with subtest("[${image_id}] lxc-generator compatibility"):
-                        with subtest("[${image_id}] lxc-container generator configures plain container"):
-                            # default container is plain
-                            server.succeed(f"incus exec {instance_name} test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
-
-                            server.check_instance_sysctl(instance_name)
-
-                        with subtest("[${image_id}] lxc-container generator configures nested container"):
-                            server.set_instance_config(instance_name, "security.nesting=true", restart=True)
-
-                            server.fail(f"incus exec {instance_name} test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
-                            target = server.succeed(f"incus exec {instance_name} readlink -- -f /run/systemd/system/systemd-binfmt.service").strip()
-                            assert target == "/dev/null", "lxc generator did not correctly mask /run/systemd/system/systemd-binfmt.service"
-
-                            server.check_instance_sysctl(instance_name)
-
-                    with subtest("[${image_id}] lxcfs"):
-                        with subtest("[${image_id}] mounts lxcfs overlays"):
-                            server.succeed(f"incus exec {instance_name} mount | grep 'lxcfs on /proc/cpuinfo type fuse.lxcfs'")
-                            server.succeed(f"incus exec {instance_name} mount | grep 'lxcfs on /proc/meminfo type fuse.lxcfs'")
-
-                        with subtest("[${image_id}] supports per-instance lxcfs"):
-                            server.succeed(f"incus stop {instance_name}")
-                            server.fail(f"pgrep -a lxcfs | grep 'incus/devices/{instance_name}/lxcfs'")
-
-                            server.succeed("incus config set instances.lxcfs.per_instance=true")
-
-                            server.succeed(f"incus start {instance_name}")
-                            server.wait_for_instance(instance_name)
-                            server.succeed(f"pgrep -a lxcfs | grep 'incus/devices/{instance_name}/lxcfs'")
-                  ''
-                  + lib.optionalString (config.copyChannel) ''
-                    with subtest("[${image_id}] channel copied correctly"):
-                        server.succeed(f"incus exec {instance_name} -- systemctl status nix-channel-init.service")
-                  ''
-                )
+                +
+                  lib.optionalString (config.type == "container")
+                    # python
+                    ''
+                      with subtest("[${image_id}] switch-to-configuration updates /sbin/init via installBootLoader"):
+                          # Remove /sbin/init so we can verify installBootLoader recreates it
+                          server.succeed(f"incus exec {instance_name} -- rm -f /sbin/init")
+                          server.fail(f"incus exec {instance_name} -- test -e /sbin/init")
+
+                          server.succeed(
+                              f"incus exec {instance_name} -- /run/current-system/bin/switch-to-configuration switch"
+                          )
+
+                          # Verify installBootLoader recreated /sbin/init pointing to the system's init
+                          server.succeed(f"incus exec {instance_name} -- test -x /sbin/init")
+                          target = server.succeed(f"incus exec {instance_name} -- readlink -f /sbin/init").strip()
+                          current = server.succeed(f"incus exec {instance_name} -- readlink -f /run/current-system/init").strip()
+                          assert target == current, f"/sbin/init -> {target}, expected {current}"
+
+                      # TODO troubleshoot VM hot memory resizing which was introduced in 6.12
+                      with subtest("[${image_id}] memory limits can be hotplug changed"):
+                          server.set_instance_config(instance_name, "limits.memory=512MB")
+                          # can't use lsmem since it sees the host's memory size
+                          server.wait_instance_exec_success(instance_name, "grep 'MemTotal:[[:space:]]*500000 kB' /proc/meminfo", timeout=1)
+
+                      # verify the patched container systemd generator from `pkgs.distrobuilder.generator`
+                      with subtest("[${image_id}] lxc-generator compatibility"):
+                          with subtest("[${image_id}] lxc-container generator configures plain container"):
+                              # default container is plain
+                              server.succeed(f"incus exec {instance_name} test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
+
+                              server.check_instance_sysctl(instance_name)
+
+                          with subtest("[${image_id}] lxc-container generator configures nested container"):
+                              server.set_instance_config(instance_name, "security.nesting=true", restart=True)
+
+                              server.fail(f"incus exec {instance_name} test -- -e /run/systemd/system/service.d/zzz-lxc-service.conf")
+                              target = server.succeed(f"incus exec {instance_name} readlink -- -f /run/systemd/system/systemd-binfmt.service").strip()
+                              assert target == "/dev/null", "lxc generator did not correctly mask /run/systemd/system/systemd-binfmt.service"
+
+                              server.check_instance_sysctl(instance_name)
+
+                      with subtest("[${image_id}] lxcfs"):
+                          with subtest("[${image_id}] mounts lxcfs overlays"):
+                              server.succeed(f"incus exec {instance_name} mount | grep 'lxcfs on /proc/cpuinfo type fuse.lxcfs'")
+                              server.succeed(f"incus exec {instance_name} mount | grep 'lxcfs on /proc/meminfo type fuse.lxcfs'")
+
+                          with subtest("[${image_id}] supports per-instance lxcfs"):
+                              server.succeed(f"incus stop {instance_name}")
+                              server.fail(f"pgrep -a lxcfs | grep 'incus/devices/{instance_name}/lxcfs'")
+
+                              server.succeed("incus config set instances.lxcfs.per_instance=true")
+
+                              server.succeed(f"incus start {instance_name}")
+                              server.wait_for_instance(instance_name)
+                              server.succeed(f"pgrep -a lxcfs | grep 'incus/devices/{instance_name}/lxcfs'")
+                    ''
+
                 #
                 # virtual-machine specific
                 #
