From: "Mark Vainomaa" <mikroskeem@mikroskeem.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.docker-tools-host: init
Date: Sun, 22 Nov 2026 14:23:01 +0000
Message-ID: <591746.patch.1d7a1d90ecc0@nixpkgs.nixlore.dev>
In-Reply-To: <591746@nixpkgs.nixlore.dev>
References: <591746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591746/commits/1d7a1d90ecc00ad6cfaf8fa28beceae82526ef0c
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/all-tests.nix         |  1 +
 nixos/tests/docker-tools-host.nix | 58 +++++++++++++++++++++++++++++++
 2 files changed, 59 insertions(+)
 create mode 100644 nixos/tests/docker-tools-host.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 2cd81532012f..12a561855ecd 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -573,6 +573,7 @@ in
   docker-rootless = runTestOn [ "aarch64-linux" "x86_64-linux" ] ./docker-rootless.nix;
   docker-tools = runTestOn [ "x86_64-linux" ] ./docker-tools.nix;
   docker-tools-cross = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./docker-tools-cross.nix;
+  docker-tools-host = runTest ./docker-tools-host.nix;
   docker-tools-nix-shell = runTest ./docker-tools-nix-shell.nix;
   docker-tools-overlay = runTestOn [ "x86_64-linux" ] ./docker-tools-overlay.nix;
   docling-serve = runTest ./docling-serve.nix;
diff --git a/nixos/tests/docker-tools-host.nix b/nixos/tests/docker-tools-host.nix
new file mode 100644
index 000000000000..78b90ba6adf3
--- /dev/null
+++ b/nixos/tests/docker-tools-host.nix
@@ -0,0 +1,58 @@
+# Builds the same image with the dockerTools of the machine running the test
+# and with the dockerTools of the VM, and checks that the two are identical.
+# On a Linux host both are the same system. On a Darwin host this checks that
+# an image built on macOS matches one built on Linux.
+# nix-build -A nixosTests.docker-tools-host --argstr system aarch64-darwin
+{
+  config,
+  hostPkgs,
+  lib,
+  ...
+}:
+let
+  pkgs = config.node.pkgs;
+
+  image =
+    dockerTools:
+    dockerTools.buildLayeredImage {
+      name = "docker-tools-host";
+      tag = "latest";
+      architecture = pkgs.stdenv.hostPlatform.go.GOARCH;
+      compressor = "none";
+      contents = [ pkgs.hello ];
+      # A symlink in the customisation layer as well.
+      extraCommands = "ln -s bin/hello hello";
+      config.Cmd = [ "/bin/hello" ];
+    };
+
+  fromHost = image hostPkgs.dockerTools;
+  fromNode = image pkgs.dockerTools;
+in
+{
+  name = "docker-tools-host";
+  meta = with lib.maintainers; {
+    maintainers = [ mikroskeem ];
+  };
+
+  nodes = {
+    docker =
+      { ... }:
+      {
+        virtualisation = {
+          diskSize = 3072;
+          docker.enable = true;
+        };
+      };
+  };
+
+  testScript = ''
+    docker.wait_for_unit("sockets.target")
+
+    with subtest("Images built by the host and by the VM are identical"):
+        docker.succeed("cmp ${fromHost} ${fromNode}")
+
+    with subtest("The image built by the host runs"):
+        docker.succeed("docker load --input='${fromHost}'")
+        docker.succeed("docker run --rm docker-tools-host:latest | grep 'Hello, world!'")
+  '';
+}
