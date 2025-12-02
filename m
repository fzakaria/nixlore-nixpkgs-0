From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.console-xkb-and-i18n: init
Date: Tue, 02 Dec 2025 13:51:16 +0000
Message-ID: <467132.patch.5878d67db747@nixpkgs.nixlore.dev>
In-Reply-To: <467132@nixpkgs.nixlore.dev>
References: <467132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467132/commits/5878d67db747de863c7b8c06faeeeef49c08e0d3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Based upon reproducer posted here:

https://github.com/NixOS/nixpkgs/issues/445666#issuecomment-3331002679
---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/console-xkb-and-i18n.nix | 23 +++++++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 nixos/tests/console-xkb-and-i18n.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4edc8777cf16..0e3e7506ee6d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -385,6 +385,7 @@ in
   collectd = runTest ./collectd.nix;
   commafeed = runTest ./commafeed.nix;
   connman = runTest ./connman.nix;
+  console-xkb-and-i18n = runTest ./console-xkb-and-i18n.nix;
   consul = runTest ./consul.nix;
   consul-template = runTest ./consul-template.nix;
   containers-bridge = runTest ./containers-bridge.nix;
diff --git a/nixos/tests/console-xkb-and-i18n.nix b/nixos/tests/console-xkb-and-i18n.nix
new file mode 100644
index 000000000000..6dfada160e56
--- /dev/null
+++ b/nixos/tests/console-xkb-and-i18n.nix
@@ -0,0 +1,23 @@
+{ lib, ... }:
+{
+  name = "console-xkb-and-i18n";
+  meta.maintainers = with lib.maintainers; [ doronbehar ];
+
+  nodes = {
+    # Nothing to run on this node, a bug (TODO: where?) is causing a builder of
+    # the configuration to fail. See:
+    #
+    # - https://github.com/NixOS/nixpkgs/issues/445666
+    # - https://github.com/NixOS/nixpkgs/issues/411374
+    #
+    x = {
+      i18n.defaultLocale = "eo";
+      console.useXkbConfig = true;
+      services.xserver.xkb = {
+        layout = "us";
+        variant = "colemak";
+      };
+    };
+  };
+  testScript = { nodes, ... }: "";
+}
