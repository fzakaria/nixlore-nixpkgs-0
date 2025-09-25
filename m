From: "pinage404" <pinage404@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] zellij: test service localy
Date: Thu, 25 Sep 2025 18:33:58 +0000
Message-ID: <446117.patch.93efed6c0a6b@nixpkgs.nixlore.dev>
In-Reply-To: <446117@nixpkgs.nixlore.dev>
References: <446117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446117/commits/93efed6c0a6bd2d68c1f30971814500aa2f03c28
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/zellij/default.nix | 50 ++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)
 create mode 100644 nixos/tests/zellij/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 647f548ba3d3..954b302773c7 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1936,6 +1936,7 @@ in
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zapret2 = runTest ./zapret2.nix;
+  zellij = runTest ./zellij/default.nix;
   zenohd = runTest ./zenohd.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = import ./zfs.nix { inherit system pkgs runTest; };
diff --git a/nixos/tests/zellij/default.nix b/nixos/tests/zellij/default.nix
new file mode 100644
index 000000000000..899c837e7e49
--- /dev/null
+++ b/nixos/tests/zellij/default.nix
@@ -0,0 +1,50 @@
+{
+  pkgs,
+  ...
+}:
+
+let
+  port = 8085;
+in
+{
+  name = "zellij";
+
+  nodes = {
+    local = {
+      imports = [
+        ../common/user-account.nix
+      ];
+
+      services.zellij = {
+        enable = true;
+        user = "alice";
+        web = {
+          enable = true;
+          port = port;
+        };
+      };
+
+      environment.etc."zellij/config.kdl".text = ""; # without this, the server seems to not start in the test, but it seems to work in real world
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      user_name = "alice"
+
+      start_all()
+
+      local.succeed(f"loginctl enable-linger {user_name}")
+
+      with subtest("Wait all VMs to be ready"):
+          local.wait_for_unit("default.target")
+
+      with subtest("Package is installed"):
+          local.succeed(f"su - {user_name} --command 'command -v zellij'")
+
+      with subtest("Server works localy"):
+          local.wait_for_unit("zellij-web.service", user_name)
+          local.succeed("curl --silent --show-error http://localhost:${toString port}/")
+    '';
+}
