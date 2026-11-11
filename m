From: "BenZuckier" <ben@anterior.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/resolvconf: add container test
Date: Wed, 11 Nov 2026 03:27:43 +0000
Message-ID: <586540.patch.6ce683d73a86@nixpkgs.nixlore.dev>
In-Reply-To: <586540@nixpkgs.nixlore.dev>
References: <586540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586540/commits/6ce683d73a865ad29a0ad8e9e08cc0836bca22fe
X-GitHub-Login: BenZuckier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix      |  1 +
 nixos/tests/containers-dns.nix | 12 ++++++++++++
 2 files changed, 13 insertions(+)
 create mode 100644 nixos/tests/containers-dns.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9c6ca914b1d8..21a8524bca5e 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -465,6 +465,7 @@ in
   consul-template = runTest ./consul-template.nix;
   containers-bridge = runTest ./containers-bridge.nix;
   containers-custom-pkgs = runTest ./containers-custom-pkgs.nix;
+  containers-dns = runTest ./containers-dns.nix;
   containers-ephemeral = runTest ./containers-ephemeral.nix;
   containers-eval = import ./containers-eval.nix { inherit pkgs; };
   containers-extra_veth = runTest ./containers-extra_veth.nix;
diff --git a/nixos/tests/containers-dns.nix b/nixos/tests/containers-dns.nix
new file mode 100644
index 000000000000..38813d8653ad
--- /dev/null
+++ b/nixos/tests/containers-dns.nix
@@ -0,0 +1,12 @@
+{ lib, ... }:
+{
+  name = "containers-dns";
+  meta.maintainers = with lib.maintainers; [ BenZuckier ];
+  containers.machine = {
+    security.wrappers = { };
+    networking.resolvconf.enable = true;
+  };
+  testScript = ''
+    machine.wait_for_unit("resolvconf.service")
+  '';
+}
