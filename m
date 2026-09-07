From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/nix-remote-build: init
Date: Mon, 07 Sep 2026 13:23:00 +0000
Message-ID: <560886.patch.abfeb77c64f5@nixpkgs.nixlore.dev>
In-Reply-To: <560886@nixpkgs.nixlore.dev>
References: <560886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560886/commits/abfeb77c64f502e732c64c399bda9b3d21daae7b
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |  1 +
 nixos/tests/nix/remote-build.nix | 74 ++++++++++++++++++++++++++++++++
 2 files changed, 75 insertions(+)
 create mode 100644 nixos/tests/nix/remote-build.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a3a85aa344dc..8c98d3806207 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1227,6 +1227,7 @@ in
   nix-ld = runTest ./nix-ld.nix;
   nix-local-store = runTest ./nix-local-store.nix;
   nix-misc = handleTest ./nix/misc.nix { };
+  nix-remote-build = runTest ./nix/remote-build.nix;
   nix-required-mounts = runTest ./nix-required-mounts;
   nix-serve = runTest ./nix-serve.nix;
   nix-serve-ssh = runTest ./nix-serve-ssh.nix;
diff --git a/nixos/tests/nix/remote-build.nix b/nixos/tests/nix/remote-build.nix
new file mode 100644
index 000000000000..a571ff28f21b
--- /dev/null
+++ b/nixos/tests/nix/remote-build.nix
@@ -0,0 +1,74 @@
+{ pkgs, lib, ... }:
+let
+  inherit (import ../ssh-keys.nix pkgs) snakeOilEd25519PrivateKey snakeOilEd25519PublicKey;
+in
+{
+  name = "nix-remote-build";
+
+  meta.maintainers = with lib.maintainers; [ h7x4 ];
+
+  nodes = {
+    builder = {
+      networking.hostName = "myBuildMachine";
+      services.openssh.enable = true;
+      users.users.root.openssh.authorizedKeys.keys = [ snakeOilEd25519PublicKey ];
+    };
+
+    client = {
+      nix.settings.max-jobs = 0;
+      nix.settings.substituters = lib.mkForce [ ];
+      nix.distributedBuilds = true;
+      nix.buildMachines = [
+        {
+          hostName = "myBuildMachine";
+          system = pkgs.stdenv.hostPlatform.system;
+          sshUser = "root";
+          sshKey = "/root/.ssh/id_ed25519";
+        }
+      ];
+
+      programs.ssh.extraConfig = ''
+        Host myBuildMachine
+          StrictHostKeyChecking no
+          UserKnownHostsFile /dev/null
+      '';
+    };
+  };
+
+  testScript =
+    let
+      remoteBuildExpr = pkgs.writeText "remote-build-test.nix" ''
+        derivation {
+          name = "remote-build-test";
+          system = builtins.currentSystem;
+          builder = "/bin/sh";
+          args = [ "-c" "echo -n hello > $out" ];
+        }
+      '';
+    in
+    ''
+      start_all()
+
+      builder.wait_for_unit("sshd.service")
+      client.wait_for_unit("multi-user.target")
+
+      client.succeed(
+          "install -Dm600 ${snakeOilEd25519PrivateKey} /root/.ssh/id_ed25519"
+      )
+
+      with subtest("Client can reach the remote builder over ssh"):
+          client.succeed("ssh -o BatchMode=yes myBuildMachine true")
+
+      with subtest("Builds are delegated to the remote builder"):
+          out = client.succeed(
+              "nix-build -o /root/result ${remoteBuildExpr} 2>&1"
+          )
+          assert "on 'ssh://root@myBuildMachine'" in out, (
+              f"expected nix-build to report delegating the build to 'builder', got:\n{out}"
+          )
+
+          nix_store_path = client.succeed("readlink -f /root/result").strip()
+          assert builder.succeed(f"cat {nix_store_path}").strip() == "hello"
+          assert client.succeed(f"cat {nix_store_path}").strip() == "hello"
+    '';
+}
