From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/comfyui: test declarative custom nodes
Date: Fri, 07 Aug 2026 06:00:44 +0000
Message-ID: <550095.patch.9bcc344d14dd@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095/commits/9bcc344d14ddfa452a681508dc6b2c80a78685a6
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/comfyui.nix             | 82 +++++++++++++++++++++++++++++
 pkgs/by-name/co/comfyui/package.nix |  3 ++
 3 files changed, 86 insertions(+)
 create mode 100644 nixos/tests/comfyui.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index fcf37b6fc2f5..a1b70dd9e64d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -460,6 +460,7 @@ in
   code-server = runTest ./code-server.nix;
   coder = runTest ./coder.nix;
   collectd = runTest ./collectd.nix;
+  comfyui = runTest ./comfyui.nix;
   commafeed = runTest ./commafeed.nix;
   connman = runTest ./connman.nix;
   console = runTest ./console.nix;
diff --git a/nixos/tests/comfyui.nix b/nixos/tests/comfyui.nix
new file mode 100644
index 000000000000..c4f7a30c730a
--- /dev/null
+++ b/nixos/tests/comfyui.nix
@@ -0,0 +1,82 @@
+{
+  pkgs,
+  ...
+}:
+
+let
+  # A directory-style custom node with a Python dependency that is not part of
+  # ComfyUI's own appDependencies.  This exercises the pythonDeps contract
+  # without pretending that a fake node is a real upstream package.
+  testNode = pkgs.buildComfyUICustomNode {
+    pname = "comfyui-test-node";
+    version = "0";
+
+    src = pkgs.runCommand "comfyui-test-node-src" { } ''
+      mkdir -p $out
+      cat > $out/__init__.py <<'EOF'
+      import toml
+
+      NODE_CLASS_MAPPINGS = { }
+      NODE_DISPLAY_NAME_MAPPINGS = { }
+      EOF
+    '';
+
+    pythonDeps = ps: [ ps.toml ];
+  };
+in
+{
+  name = "comfyui";
+  meta.maintainers = with pkgs.lib.maintainers; [ knightfemale ];
+
+  nodes.machine = {
+    services.comfyui = {
+      enable = true;
+      extraArgs = [ "--cpu" ];
+      customNodes = [
+        pkgs.comfyui-custom-nodes.comfyui-crystools
+        testNode
+      ];
+    };
+
+    virtualisation = {
+      cores = 2;
+      memorySize = 4096;
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      pythonEnv = nodes.machine.services.comfyui.finalPackage.pythonEnv;
+    in
+    ''
+      start_all()
+      machine.wait_for_unit("comfyui.service")
+      machine.wait_for_open_port(8188)
+
+      # Nodes are linked from the store, not copied into the mutable data directory.
+      machine.succeed("test -L /var/lib/comfyui/custom_nodes/ComfyUI-Crystools")
+      machine.succeed("readlink -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools | grep -q '^/nix/store'")
+      machine.succeed("test -f /var/lib/comfyui/custom_nodes/ComfyUI-Crystools/__init__.py")
+      machine.succeed("test -L /var/lib/comfyui/custom_nodes/comfyui-test-node")
+
+      # pythonDeps from real and synthetic custom node packages are merged into
+      # ComfyUI's Python env.
+      machine.succeed("${pythonEnv}/bin/python -c 'import deepdiff, piexif, cpuinfo'")
+      machine.succeed("${pythonEnv}/bin/python -c 'import toml'")
+
+      # The real node is actually discovered by ComfyUI, not just present on disk.
+      machine.wait_until_succeeds(
+        "${pkgs.curl}/bin/curl -fsS http://127.0.0.1:8188/object_info | ${pkgs.gnugrep}/bin/grep -q 'Crystools'"
+      )
+
+      # Manually installed nodes survive a restart; the declarative links are rebuilt.
+      machine.succeed("mkdir -p /var/lib/comfyui/custom_nodes/Manual")
+      machine.succeed("echo manual > /var/lib/comfyui/custom_nodes/Manual/manual.txt")
+      machine.systemctl("restart", "comfyui")
+      machine.wait_for_unit("comfyui.service")
+      machine.wait_for_open_port(8188)
+      machine.succeed("test -f /var/lib/comfyui/custom_nodes/Manual/manual.txt")
+      machine.succeed("test -L /var/lib/comfyui/custom_nodes/ComfyUI-Crystools")
+    '';
+}
diff --git a/pkgs/by-name/co/comfyui/package.nix b/pkgs/by-name/co/comfyui/package.nix
index 387743acae9e..cdd7bc8e23e2 100644
--- a/pkgs/by-name/co/comfyui/package.nix
+++ b/pkgs/by-name/co/comfyui/package.nix
@@ -7,6 +7,7 @@
   gnutar,
   gzip,
   nix-update,
+  nixosTests,
   makeBinaryWrapper,
   python3,
   stdenvNoCC,
@@ -109,6 +110,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     inherit python pythonEnv;
 
+    tests.comfyui = nixosTests.comfyui;
+
     updateScript = lib.getExe (writeShellApplication {
       name = "update-comfyui";
       runtimeInputs = [
