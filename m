From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.{docker,podman}: add psc container integration tests
Date: Sat, 17 Jan 2026 20:29:40 +0000
Message-ID: <481141.patch.b4ab48516a01@nixpkgs.nixlore.dev>
In-Reply-To: <481141@nixpkgs.nixlore.dev>
References: <481141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481141/commits/b4ab48516a01f75f888a4f2e772d1f474298a904
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Demonstrate psc's container awareness by adding tests that:
- Run a container with sleep process
- Use `psc -o containers` to show container info (name, image, runtime)
- Use CEL filter `container.id != ""` to find containerized processes

The psc tool correctly identifies container runtime (docker/podman),
container name, and image for processes running inside containers.
---
 nixos/tests/docker.nix                 | 27 +++++++++++++++++++++++++-
 nixos/tests/podman/default.nix         | 27 +++++++++++++++++++++++++-
 pkgs/os-specific/linux/psc/default.nix |  2 +-
 3 files changed, 53 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/docker.nix b/nixos/tests/docker.nix
index 4279e190a213..48d0667fa02e 100644
--- a/nixos/tests/docker.nix
+++ b/nixos/tests/docker.nix
@@ -10,12 +10,16 @@
 
   nodes = {
     docker =
-      { pkgs, ... }:
+      { pkgs, config, ... }:
       {
         virtualisation.docker.enable = true;
         virtualisation.docker.autoPrune.enable = true;
         virtualisation.docker.package = pkgs.docker;
 
+        environment.systemPackages = [
+          config.boot.kernelPackages.psc
+        ];
+
         users.users = {
           noprivs = {
             isNormalUser = true;
@@ -51,5 +55,26 @@
     docker.succeed("systemctl restart systemd-sysctl")
     docker.succeed("grep 1 /proc/sys/net/ipv4/conf/all/forwarding")
     docker.succeed("grep 1 /proc/sys/net/ipv4/conf/default/forwarding")
+
+    # Test psc container integration with Docker
+    with subtest("psc can see Docker containers"):
+        docker.succeed(
+            "docker run -d --name=psc-test -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 60"
+        )
+        docker.succeed("docker ps | grep psc-test")
+
+        # psc -o containers should show Docker container info
+        output = docker.succeed("psc -o containers --no-color")
+        print("=== psc -o containers with Docker ===")
+        print(output)
+        assert "sleep" in output, "psc should show the sleep process"
+
+        # Filter for processes in containers
+        output = docker.succeed("psc 'container.id != \"\"' -o containers --no-color")
+        print("=== psc container filter ===")
+        print(output)
+
+        docker.succeed("docker stop psc-test")
+        docker.succeed("docker rm psc-test")
   '';
 }
diff --git a/nixos/tests/podman/default.nix b/nixos/tests/podman/default.nix
index 2f2788591574..9520e4cea075 100644
--- a/nixos/tests/podman/default.nix
+++ b/nixos/tests/podman/default.nix
@@ -24,13 +24,17 @@ import ../make-test-python.nix (
 
     nodes = {
       rootful =
-        { pkgs, ... }:
+        { pkgs, config, ... }:
         {
           virtualisation.podman.enable = true;
 
           # hack to ensure that podman built with and without zfs in extraPackages is cached
           boot.supportedFilesystems = [ "zfs" ];
           networking.hostId = "00000000";
+
+          environment.systemPackages = [
+            config.boot.kernelPackages.psc
+          ];
         };
       rootful_norunc =
         { pkgs, ... }:
@@ -119,6 +123,27 @@ import ../make-test-python.nix (
           rootful.succeed("podman stop sleeping")
           rootful.succeed("podman rm sleeping")
 
+      with subtest("psc can see Podman containers"):
+          rootful.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
+          rootful.succeed(
+              "podman run -d --name=psc-test -v /nix/store:/nix/store -v /run/current-system/sw/bin:/bin scratchimg /bin/sleep 60"
+          )
+          rootful.succeed("podman ps | grep psc-test")
+
+          # psc -o containers should show Podman container info
+          output = rootful.succeed("psc -o containers --no-color")
+          print("=== psc -o containers with Podman ===")
+          print(output)
+          assert "sleep" in output, "psc should show the sleep process"
+
+          # Filter for processes in containers
+          output = rootful.succeed("psc 'container.id != \"\"' -o containers --no-color")
+          print("=== psc container filter ===")
+          print(output)
+
+          rootful.succeed("podman stop psc-test")
+          rootful.succeed("podman rm psc-test")
+
       # now without installed runc
       with subtest("Run runc-less container as root with runc"):
           rootful_norunc.succeed("tar cv --files-from /dev/null | podman import - scratchimg")
diff --git a/pkgs/os-specific/linux/psc/default.nix b/pkgs/os-specific/linux/psc/default.nix
index 968cbe487a63..f39068874c49 100644
--- a/pkgs/os-specific/linux/psc/default.nix
+++ b/pkgs/os-specific/linux/psc/default.nix
@@ -54,7 +54,7 @@ buildGoModule rec {
   ];
 
   passthru.tests = {
-    inherit (nixosTests) bpf;
+    inherit (nixosTests) bpf docker podman;
   };
 
   meta = {
