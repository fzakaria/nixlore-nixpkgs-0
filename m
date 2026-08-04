From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/act: init
Date: Tue, 04 Aug 2026 06:18:30 +0000
Message-ID: <549034.patch.fea47222309e@nixpkgs.nixlore.dev>
In-Reply-To: <549034@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034/commits/fea47222309eb981dabf4d7be2e0bf4ffb59be50
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/module-list.nix                 |  1 +
 nixos/modules/programs/act.nix                | 71 ++++++++++++++
 nixos/tests/act.nix                           | 93 +++++++++++++++++++
 nixos/tests/all-tests.nix                     |  1 +
 5 files changed, 168 insertions(+)
 create mode 100644 nixos/modules/programs/act.nix
 create mode 100644 nixos/tests/act.nix

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 98122d6eb157..f906d56dfcea 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -30,6 +30,8 @@
 
 - [Gradient](https://github.com/wavelens/gradient), a Nix-based continuous integration system. Available as [services.gradient](#opt-services.gradient.enable).
 
+- [act](https://github.com/nektos/act), run your GitHub Actions locally.  Available as [programs.act](#opt-programs.act.enable).
+
 - [Portmaster](https://safing.io/portmaster/), a privacy-focused application
   firewall, is available through
   [services.portmaster](#opt-services.portmaster.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 58bc07ceb143..81655f62e8e1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -164,6 +164,7 @@
   ./misc/wordlist.nix
   ./programs/_1password-gui.nix
   ./programs/_1password.nix
+  ./programs/act.nix
   ./programs/alvr.nix
   ./programs/amnezia-vpn.nix
   ./programs/appgate-sdp.nix
diff --git a/nixos/modules/programs/act.nix b/nixos/modules/programs/act.nix
new file mode 100644
index 000000000000..0ea0136e1137
--- /dev/null
+++ b/nixos/modules/programs/act.nix
@@ -0,0 +1,71 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.programs.act;
+  podmanCfg = config.virtualisation.podman;
+
+  # act looks for the Docker socket and the rootful Podman socket before the
+  # rootless one, so point it at the Podman socket of the calling user.
+  podmanAct = pkgs.writeShellScriptBin "act" ''
+    if [ -z "$DOCKER_HOST" ]; then
+      if [ "$UID" = 0 ]; then
+        export DOCKER_HOST=unix:///run/podman/podman.sock
+      else
+        export DOCKER_HOST="unix://''${XDG_RUNTIME_DIR:-/run/user/$UID}/podman/podman.sock"
+      fi
+    fi
+    exec ${lib.getExe cfg.package} "$@"
+  '';
+in
+{
+  options.programs.act = {
+    enable = lib.mkEnableOption "act, a tool to run GitHub Actions locally";
+
+    package = lib.mkPackageOption pkgs "act" { };
+
+    backend = lib.mkOption {
+      type = lib.types.enum [
+        "docker"
+        "podman"
+      ];
+      default = "docker";
+      description = ''
+        Container engine that act runs jobs with.  The selected engine is
+        enabled, and act uses it even when both engines are installed.  With
+        Podman, act connects to the Podman socket of the calling user, which is
+        the rootful one for root, unless {env}`DOCKER_HOST` is set.  With
+        Docker, the rootful daemon is not enabled when rootless Docker is, or
+        when Podman already provides the {command}`docker` command or socket.
+
+        Upstream only supports Docker, so Podman may not work with every
+        workflow.  With rootful Docker, users need to be in the `docker` group.
+        When Podman provides the {command}`docker` command or socket instead,
+        act uses the rootful Podman socket, which needs the `podman` group.
+      '';
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    # Wrapper must win over an unwrapped act from another module
+    environment.systemPackages = [
+      (if cfg.backend == "podman" then lib.hiPrio podmanAct else cfg.package)
+    ];
+
+    # Podman's Docker compatibility options conflict with rootful Docker.  Only
+    # define true, so that other modules enabling Docker by default still merge.
+    virtualisation.docker.enable = lib.mkIf (
+      cfg.backend == "docker"
+      && !(
+        config.virtualisation.docker.rootless.enable
+        || podmanCfg.enable && (podmanCfg.dockerCompat || podmanCfg.dockerSocket.enable)
+      )
+    ) (lib.mkDefault true);
+    virtualisation.podman.enable = lib.mkIf (cfg.backend == "podman") (lib.mkDefault true);
+  };
+
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+}
diff --git a/nixos/tests/act.nix b/nixos/tests/act.nix
new file mode 100644
index 000000000000..ccededc1d387
--- /dev/null
+++ b/nixos/tests/act.nix
@@ -0,0 +1,93 @@
+{ lib, pkgs, ... }:
+let
+  # act starts job containers with `tail -f /dev/null` and runs steps in bash.
+  # The marker file shows that the step ran inside the container.
+  image = pkgs.dockerTools.buildImage {
+    name = "localhost/act-test";
+    tag = "latest";
+    copyToRoot = pkgs.buildEnv {
+      name = "act-test-root";
+      paths = [
+        pkgs.bash
+        pkgs.coreutils
+        (pkgs.writeTextDir "etc/act-test" "act-test")
+      ];
+      pathsToLink = [
+        "/bin"
+        "/etc"
+      ];
+    };
+  };
+
+  workflow = pkgs.writeText "test.yml" ''
+    on: push
+    jobs:
+      test:
+        runs-on: ubuntu-latest
+        steps:
+          - run: echo "hello from the $(cat /etc/act-test) container"
+  '';
+
+  common = {
+    programs.act.enable = true;
+    environment.systemPackages = [ pkgs.git ];
+    users.users.alice.isNormalUser = true;
+  };
+in
+{
+  name = "act";
+  meta.maintainers = with lib.maintainers; [ yiyu ];
+
+  nodes = {
+    docker = {
+      imports = [ common ];
+      users.users.alice.extraGroups = [ "docker" ];
+    };
+
+    # Docker and an unwrapped act are installed too, which would bypass Podman
+    podman = {
+      imports = [ common ];
+      programs.act.backend = "podman";
+      virtualisation.docker.enable = true;
+      environment.systemPackages = [ pkgs.act ];
+    };
+  };
+
+  testScript = ''
+    import shlex
+
+
+    def su_cmd(cmd, user="alice"):
+        return f"su {user} -l -c {shlex.quote(cmd)}"
+
+
+    def run_workflow(machine, engine):
+        machine.succeed(su_cmd(f"{engine} load --input ${image}"))
+        machine.succeed(
+            su_cmd(
+                "mkdir -p repo/.github/workflows"
+                " && cp ${workflow} repo/.github/workflows/test.yml"
+                " && git -C repo init --quiet"
+                " && git -C repo add ."
+                " && git -C repo -c user.name=alice -c user.email=alice@localhost commit --quiet -m init"
+            )
+        )
+        output = machine.succeed(
+            su_cmd("cd repo && act --pull=false -P ubuntu-latest=localhost/act-test:latest 2>&1")
+        )
+        print(output)
+        assert "hello from the act-test container" in output, f"workflow did not run with {engine}"
+
+
+    start_all()
+
+    docker.wait_for_unit("sockets.target")
+    run_workflow(docker, "docker")
+
+    podman.wait_for_unit("sockets.target")
+    podman.succeed("loginctl enable-linger alice")
+    podman.wait_for_unit("user@1000.service")
+    podman.wait_for_unit("podman.socket", "alice")
+    run_workflow(podman, "podman")
+  '';
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 38c82878339c..07d1a442f655 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -240,6 +240,7 @@ in
     inherit runTest lib;
   };
   acme-dns = runTest ./acme-dns.nix;
+  act = runTest ./act.nix;
   activation = pkgs.callPackage ../modules/system/activation/test.nix { };
   activation-bashless = runTest ./activation/bashless.nix;
   activation-bashless-closure = pkgs.callPackage ./activation/bashless-closure.nix { };
