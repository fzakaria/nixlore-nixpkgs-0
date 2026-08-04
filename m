From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] nixos/tests/ioquake3: rename from quake3
Date: Tue, 04 Aug 2026 06:59:50 +0000
Message-ID: <549043.patch.60ca1f4f38e5@nixpkgs.nixlore.dev>
In-Reply-To: <549043@nixpkgs.nixlore.dev>
References: <549043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549043/commits/60ca1f4f38e52bf1eca0555d0d6f19300bf53638
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/ioquake3.nix  | 101 ++++++++++++++++++++++++++++++++++++++
 nixos/tests/quake3.nix    | 101 --------------------------------------
 3 files changed, 102 insertions(+), 102 deletions(-)
 create mode 100644 nixos/tests/ioquake3.nix
 delete mode 100644 nixos/tests/quake3.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 47c566171e56..6a38ecb43c8d 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -866,6 +866,7 @@ in
   invidious = runTest ./invidious.nix;
   invoiceplane = runTest ./invoiceplane.nix;
   iodine = runTest ./iodine.nix;
+  ioquake3 = runTest ./ioquake3.nix;
   iosched = runTest ./iosched.nix;
   ipget = runTest ./ipget.nix;
   ipv6 = runTest ./ipv6.nix;
@@ -1494,7 +1495,6 @@ in
   qownnotes = runTest ./qownnotes.nix;
   qtile = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile/default.nix;
   qtile-extras = runTestOn [ "x86_64-linux" "aarch64-linux" ] ./qtile-extras/default.nix;
-  quake3 = runTest ./quake3.nix;
   qui = runTest ./qui.nix;
   quicktun = runTest ./quicktun.nix;
   quickwit = runTest ./quickwit.nix;
diff --git a/nixos/tests/ioquake3.nix b/nixos/tests/ioquake3.nix
new file mode 100644
index 000000000000..30fed3d5a380
--- /dev/null
+++ b/nixos/tests/ioquake3.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  pkgs,
+  config,
+  ...
+}:
+let
+  # Build Quake with coverage instrumentation.
+  overrides = pkgs: {
+    quake3game = pkgs.quake3game.override (args: {
+      stdenv = pkgs.stdenvAdapters.addCoverageInstrumentation args.stdenv;
+    });
+  };
+
+  client =
+    {
+      playerName,
+      ...
+    }:
+    {
+      config,
+      ...
+    }:
+    {
+      imports = [ ./common/wayland-cage.nix ];
+      hardware.graphics.enable = true;
+      services.cage.program = "${lib.getExe config.programs.ioquake3.finalPackage} +connect server";
+
+      programs.ioquake3 = {
+        enable = true;
+        settings = {
+          r_fullscreen = 0;
+          name = playerName;
+        };
+      };
+      # nixpkgs.config.packageOverrides = overrides;
+    };
+in
+{
+  name = "quake3";
+  meta.maintainers = [ lib.maintainers.onny ];
+
+  # TODO: lcov doesn't work atm
+  #makeCoverageReport = true;
+
+  nodes = {
+    server =
+      { ... }:
+      {
+        services.quake3-server = {
+          enable = true;
+          openFirewall = true;
+          settings.g_gametype = 0;
+          extraConfig = ''
+            map q3dm7
+            addbot grunt
+            addbot daemia
+          '';
+        };
+        # nixpkgs.config.packageOverrides = overrides;
+      };
+
+    client1 = client { playerName = "Foo"; };
+    client2 = client { playerName = "Bar"; };
+  };
+
+  testScript = { nodes, ... }: ''
+    start_all()
+
+    # server.wait_for_unit("q3ds")
+    client1.wait_for_unit("graphical.target")
+    client2.wait_for_unit("graphical.target")
+
+    server.wait_until_succeeds(
+        "journalctl -u q3ds.service | grep -q 'Foo.*entered the game'"
+    )
+    server.wait_until_succeeds(
+        "journalctl -u q3ds.service | grep -q 'Bar.*entered the game'"
+    )
+
+    server.sleep(10)  # wait for a while to get a nice screenshot
+
+    client1.block()
+
+    server.sleep(20)
+
+    client1.screenshot("screen1")
+    client2.screenshot("screen2")
+
+    client1.unblock()
+
+    server.sleep(10)
+
+    client1.screenshot("screen3")
+    client2.screenshot("screen4")
+
+    client1.shutdown()
+    client2.shutdown()
+    server.stop_job("quake3-server")
+  '';
+}
diff --git a/nixos/tests/quake3.nix b/nixos/tests/quake3.nix
deleted file mode 100644
index 30fed3d5a380..000000000000
--- a/nixos/tests/quake3.nix
+++ /dev/null
@@ -1,101 +0,0 @@
-{
-  lib,
-  pkgs,
-  config,
-  ...
-}:
-let
-  # Build Quake with coverage instrumentation.
-  overrides = pkgs: {
-    quake3game = pkgs.quake3game.override (args: {
-      stdenv = pkgs.stdenvAdapters.addCoverageInstrumentation args.stdenv;
-    });
-  };
-
-  client =
-    {
-      playerName,
-      ...
-    }:
-    {
-      config,
-      ...
-    }:
-    {
-      imports = [ ./common/wayland-cage.nix ];
-      hardware.graphics.enable = true;
-      services.cage.program = "${lib.getExe config.programs.ioquake3.finalPackage} +connect server";
-
-      programs.ioquake3 = {
-        enable = true;
-        settings = {
-          r_fullscreen = 0;
-          name = playerName;
-        };
-      };
-      # nixpkgs.config.packageOverrides = overrides;
-    };
-in
-{
-  name = "quake3";
-  meta.maintainers = [ lib.maintainers.onny ];
-
-  # TODO: lcov doesn't work atm
-  #makeCoverageReport = true;
-
-  nodes = {
-    server =
-      { ... }:
-      {
-        services.quake3-server = {
-          enable = true;
-          openFirewall = true;
-          settings.g_gametype = 0;
-          extraConfig = ''
-            map q3dm7
-            addbot grunt
-            addbot daemia
-          '';
-        };
-        # nixpkgs.config.packageOverrides = overrides;
-      };
-
-    client1 = client { playerName = "Foo"; };
-    client2 = client { playerName = "Bar"; };
-  };
-
-  testScript = { nodes, ... }: ''
-    start_all()
-
-    # server.wait_for_unit("q3ds")
-    client1.wait_for_unit("graphical.target")
-    client2.wait_for_unit("graphical.target")
-
-    server.wait_until_succeeds(
-        "journalctl -u q3ds.service | grep -q 'Foo.*entered the game'"
-    )
-    server.wait_until_succeeds(
-        "journalctl -u q3ds.service | grep -q 'Bar.*entered the game'"
-    )
-
-    server.sleep(10)  # wait for a while to get a nice screenshot
-
-    client1.block()
-
-    server.sleep(20)
-
-    client1.screenshot("screen1")
-    client2.screenshot("screen2")
-
-    client1.unblock()
-
-    server.sleep(10)
-
-    client1.screenshot("screen3")
-    client2.screenshot("screen4")
-
-    client1.shutdown()
-    client2.shutdown()
-    server.stop_job("quake3-server")
-  '';
-}
