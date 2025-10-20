From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] refind: init more tests
Date: Mon, 20 Oct 2025 14:00:54 +0000
Message-ID: <453874.patch.5ae654c5a314@nixpkgs.nixlore.dev>
In-Reply-To: <453874@nixpkgs.nixlore.dev>
References: <453874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453874/commits/5ae654c5a3147c749e12703e4ee62815afb4f329
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                |  2 +-
 nixos/tests/refind.nix                   | 25 ----------------------
 nixos/tests/refind/basic.nix             | 25 ++++++++++++++++++++++
 nixos/tests/refind/default.nix           |  9 ++++++++
 nixos/tests/refind/efi-no-touch-vars.nix | 25 ++++++++++++++++++++++
 nixos/tests/refind/specialisations.nix   | 27 ++++++++++++++++++++++++
 6 files changed, 87 insertions(+), 26 deletions(-)
 delete mode 100644 nixos/tests/refind.nix
 create mode 100644 nixos/tests/refind/basic.nix
 create mode 100644 nixos/tests/refind/default.nix
 create mode 100644 nixos/tests/refind/efi-no-touch-vars.nix
 create mode 100644 nixos/tests/refind/specialisations.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 7ef0a3a4a368..613a59e20468 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1299,7 +1299,7 @@ in
   redis = handleTest ./redis.nix { };
   redlib = runTest ./redlib.nix;
   redmine = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./redmine.nix { };
-  refind = runTest ./refind.nix;
+  refind = import ./refind { inherit runTest; };
   renovate = runTest ./renovate.nix;
   replace-dependencies = handleTest ./replace-dependencies { };
   reposilite = runTest ./reposilite.nix;
diff --git a/nixos/tests/refind.nix b/nixos/tests/refind.nix
deleted file mode 100644
index 9cb36f0b6035..000000000000
--- a/nixos/tests/refind.nix
+++ /dev/null
@@ -1,25 +0,0 @@
-{ lib, pkgs, ... }:
-{
-  name = "refind";
-  meta = {
-    inherit (pkgs.refind.meta) maintainers;
-  };
-
-  nodes.machine =
-    { ... }:
-    {
-      virtualisation.useBootLoader = true;
-      virtualisation.useEFIBoot = true;
-
-      boot.loader.grub.enable = false;
-      boot.loader.efi.canTouchEfiVariables = true;
-      boot.loader.refind.enable = true;
-      boot.loader.timeout = 1;
-    };
-
-  testScript = ''
-    machine.start()
-    with subtest('Machine boots correctly'):
-      machine.wait_for_unit('multi-user.target')
-  '';
-}
diff --git a/nixos/tests/refind/basic.nix b/nixos/tests/refind/basic.nix
new file mode 100644
index 000000000000..91eec79b44ad
--- /dev/null
+++ b/nixos/tests/refind/basic.nix
@@ -0,0 +1,25 @@
+{ lib, pkgs, ... }:
+{
+  name = "refind-basic";
+  meta = {
+    inherit (pkgs.refind.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.grub.enable = false;
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.refind.enable = true;
+      boot.loader.timeout = 1;
+    };
+
+  testScript = ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+  '';
+}
diff --git a/nixos/tests/refind/default.nix b/nixos/tests/refind/default.nix
new file mode 100644
index 000000000000..1b3bee34162b
--- /dev/null
+++ b/nixos/tests/refind/default.nix
@@ -0,0 +1,9 @@
+{
+  runTest,
+  ...
+}:
+{
+  basic = runTest ./basic.nix;
+  specialisations = runTest ./specialisations.nix;
+  efi-no-touch-vars = runTest ./efi-no-touch-vars.nix;
+}
diff --git a/nixos/tests/refind/efi-no-touch-vars.nix b/nixos/tests/refind/efi-no-touch-vars.nix
new file mode 100644
index 000000000000..06982560b3ec
--- /dev/null
+++ b/nixos/tests/refind/efi-no-touch-vars.nix
@@ -0,0 +1,25 @@
+{ lib, pkgs, ... }:
+{
+  name = "refind-efi-no-touch-vars";
+  meta = {
+    inherit (pkgs.refind.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      boot.loader.grub.enable = false;
+      boot.loader.efi.canTouchEfiVariables = false;
+      boot.loader.refind.enable = true;
+      boot.loader.timeout = 1;
+    };
+
+  testScript = ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+  '';
+}
diff --git a/nixos/tests/refind/specialisations.nix b/nixos/tests/refind/specialisations.nix
new file mode 100644
index 000000000000..e2775471e6e6
--- /dev/null
+++ b/nixos/tests/refind/specialisations.nix
@@ -0,0 +1,27 @@
+{ lib, pkgs, ... }:
+{
+  name = "refindspecialisations";
+  meta = {
+    inherit (pkgs.limine.meta) maintainers;
+  };
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.useBootLoader = true;
+      virtualisation.useEFIBoot = true;
+
+      specialisation.test = { };
+
+      boot.loader.grub.enable = false;
+      boot.loader.efi.canTouchEfiVariables = true;
+      boot.loader.refind.enable = true;
+      boot.loader.timeout = 1;
+    };
+
+  testScript = ''
+    machine.start()
+    with subtest('Machine boots correctly'):
+      machine.wait_for_unit('multi-user.target')
+  '';
+}
