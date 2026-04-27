From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixosTests/odoo: add new multi-process test
Date: Mon, 27 Apr 2026 11:08:54 +0000
Message-ID: <513980.patch.98a3cc147118@nixpkgs.nixlore.dev>
In-Reply-To: <513980@nixpkgs.nixlore.dev>
References: <513980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513980/commits/98a3cc1471182af269d86d762167c085e294817c
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           | 18 ++++++++++---
 nixos/tests/odoo.nix                | 31 -----------------------
 nixos/tests/odoo/multi-process.nix  | 39 +++++++++++++++++++++++++++++
 nixos/tests/odoo/single-process.nix | 34 +++++++++++++++++++++++++
 pkgs/by-name/od/odoo17/package.nix  |  2 +-
 pkgs/by-name/od/odoo18/package.nix  |  2 +-
 pkgs/by-name/od/odoo19/package.nix  |  2 +-
 7 files changed, 91 insertions(+), 37 deletions(-)
 delete mode 100644 nixos/tests/odoo.nix
 create mode 100644 nixos/tests/odoo/multi-process.nix
 create mode 100644 nixos/tests/odoo/single-process.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d167ec0c90a5..7f48a36f8915 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1168,15 +1168,27 @@ in
   octoprint = runTest ./octoprint.nix;
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
   odoo17 = runTest {
-    imports = [ ./odoo.nix ];
+    imports = [ ./odoo/single-process.nix ];
+    _module.args.package = pkgs.odoo17;
+  };
+  odoo17-multiprocess = runTest {
+    imports = [ ./odoo/multi-process.nix ];
     _module.args.package = pkgs.odoo17;
   };
   odoo18 = runTest {
-    imports = [ ./odoo.nix ];
+    imports = [ ./odoo/single-process.nix ];
+    _module.args.package = pkgs.odoo18;
+  };
+  odoo18-multiprocess = runTest {
+    imports = [ ./odoo/multi-process.nix ];
     _module.args.package = pkgs.odoo18;
   };
   odoo19 = runTest {
-    imports = [ ./odoo.nix ];
+    imports = [ ./odoo/single-process.nix ];
+    _module.args.package = pkgs.odoo19;
+  };
+  odoo19-multiprocess = runTest {
+    imports = [ ./odoo/multi-process.nix ];
     _module.args.package = pkgs.odoo19;
   };
   oh-my-zsh = runTest ./oh-my-zsh.nix;
diff --git a/nixos/tests/odoo.nix b/nixos/tests/odoo.nix
deleted file mode 100644
index 258b42ad1cd9..000000000000
--- a/nixos/tests/odoo.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  package,
-  lib,
-  ...
-}:
-{
-  name = "odoo";
-  meta.maintainers = with lib.maintainers; [ mkg20001 ];
-
-  nodes.server = {
-    services.nginx = {
-      enable = true;
-      recommendedProxySettings = true;
-    };
-
-    services.odoo = {
-      enable = true;
-      package = package;
-      autoInit = true;
-      autoInitExtraFlags = [ "--without-demo=all" ];
-      domain = "localhost";
-    };
-  };
-
-  testScript = ''
-    server.wait_for_unit("odoo.service")
-    server.wait_until_succeeds("curl -s http://localhost:8069/web/database/selector | grep '<title>Odoo</title>'")
-    server.succeed("curl -s http://localhost/web/database/selector | grep '<title>Odoo</title>'")
-    server.succeed("curl http://localhost/web/database/manager | grep 'database manager has been disabled'")
-  '';
-}
diff --git a/nixos/tests/odoo/multi-process.nix b/nixos/tests/odoo/multi-process.nix
new file mode 100644
index 000000000000..f73a37a5c9a6
--- /dev/null
+++ b/nixos/tests/odoo/multi-process.nix
@@ -0,0 +1,39 @@
+{
+  package,
+  lib,
+  ...
+}:
+{
+  name = "odoo-multi-process";
+  meta.maintainers = with lib.maintainers; [
+    mkg20001
+    xanderio
+  ];
+
+  nodes.server = {
+    services.nginx = {
+      enable = true;
+      recommendedProxySettings = true;
+    };
+
+    services.odoo = {
+      enable = true;
+      package = package;
+      autoInit = true;
+      autoInitExtraFlags = [ "--without-demo=all" ];
+      domain = "localhost";
+      settings.options.workers = 2;
+    };
+  };
+
+  testScript = # python
+    ''
+      server.wait_for_unit("odoo.service")
+      server.wait_until_succeeds(
+        "test $(journalctl -u odoo | grep -o 'Worker WorkerHTTP ([[:digit:]]*) alive' | wc -l) = 2"
+      )
+      server.wait_until_succeeds("curl -s http://localhost:8069/web/database/selector | grep '<title>Odoo</title>'")
+      server.succeed("curl -s http://localhost/web/database/selector | grep '<title>Odoo</title>'")
+      server.succeed("curl http://localhost/web/database/manager | grep 'database manager has been disabled'")
+    '';
+}
diff --git a/nixos/tests/odoo/single-process.nix b/nixos/tests/odoo/single-process.nix
new file mode 100644
index 000000000000..7658ae7a7b32
--- /dev/null
+++ b/nixos/tests/odoo/single-process.nix
@@ -0,0 +1,34 @@
+{
+  package,
+  lib,
+  ...
+}:
+{
+  name = "odoo-single-process";
+  meta.maintainers = with lib.maintainers; [
+    mkg20001
+    xanderio
+  ];
+
+  nodes.server = {
+    services.nginx = {
+      enable = true;
+      recommendedProxySettings = true;
+    };
+
+    services.odoo = {
+      enable = true;
+      package = package;
+      autoInit = true;
+      autoInitExtraFlags = [ "--without-demo=all" ];
+      domain = "localhost";
+    };
+  };
+
+  testScript = ''
+    server.wait_for_unit("odoo.service")
+    server.wait_until_succeeds("curl -s http://localhost:8069/web/database/selector | grep '<title>Odoo</title>'")
+    server.succeed("curl -s http://localhost/web/database/selector | grep '<title>Odoo</title>'")
+    server.succeed("curl http://localhost/web/database/manager | grep 'database manager has been disabled'")
+  '';
+}
diff --git a/pkgs/by-name/od/odoo17/package.nix b/pkgs/by-name/od/odoo17/package.nix
index 8befd6786dbc..35cfcf46d281 100644
--- a/pkgs/by-name/od/odoo17/package.nix
+++ b/pkgs/by-name/od/odoo17/package.nix
@@ -118,7 +118,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     updateScript = ./update.sh;
     tests = {
-      inherit (nixosTests) odoo17;
+      inherit (nixosTests) odoo17 odoo17-multiprocess;
     };
   };
 
diff --git a/pkgs/by-name/od/odoo18/package.nix b/pkgs/by-name/od/odoo18/package.nix
index 40a0449d4d83..bb2e3174eda6 100644
--- a/pkgs/by-name/od/odoo18/package.nix
+++ b/pkgs/by-name/od/odoo18/package.nix
@@ -104,7 +104,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     updateScript = ./update.sh;
     tests = {
-      inherit (nixosTests) odoo18;
+      inherit (nixosTests) odoo18 odoo18-multiprocess;
     };
   };
 
diff --git a/pkgs/by-name/od/odoo19/package.nix b/pkgs/by-name/od/odoo19/package.nix
index 862a47b0bbc0..424d722b41dd 100644
--- a/pkgs/by-name/od/odoo19/package.nix
+++ b/pkgs/by-name/od/odoo19/package.nix
@@ -99,7 +99,7 @@ python.pkgs.buildPythonApplication rec {
   passthru = {
     updateScript = ./update.sh;
     tests = {
-      inherit (nixosTests) odoo19;
+      inherit (nixosTests) odoo19 odoo19-multiprocess;
     };
   };
 
