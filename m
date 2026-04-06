From: "gkaganov" <a@a.a>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] antlr: tests making sure it runs on jdk11
Date: Mon, 06 Apr 2026 20:31:00 +0000
Message-ID: <507371.patch.a99001bd4269@nixpkgs.nixlore.dev>
In-Reply-To: <507371@nixpkgs.nixlore.dev>
References: <507371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507371/commits/a99001bd4269b45803b7bdfe8f13e2dcc464bcda
X-GitHub-Login: gkaganov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/antlr.nix     | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 nixos/tests/antlr.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5dc1b20b0293..ff7a2b20b3e4 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -219,6 +219,7 @@ in
   angie-api = runTest ./angie-api.nix;
   angrr = runTest ./angrr.nix;
   anki-sync-server = runTest ./anki-sync-server.nix;
+  antlr = runTest ./antlr.nix;
   anubis = runTest ./anubis.nix;
   anuko-time-tracker = runTest ./anuko-time-tracker.nix;
   apcupsd = runTest ./apcupsd.nix;
diff --git a/nixos/tests/antlr.nix b/nixos/tests/antlr.nix
new file mode 100644
index 000000000000..1371bdc60444
--- /dev/null
+++ b/nixos/tests/antlr.nix
@@ -0,0 +1,19 @@
+{ lib, ... }:
+{
+  name = "antlr";
+
+  containers.container =
+    { pkgs, ... }:
+    {
+      programs.java = {
+        enable = true;
+        package = pkgs.jdk11_headless;
+      };
+      environment.systemPackages = [ pkgs.antlr ];
+    };
+
+  testScript = ''
+    container.succeed('if [ -z "$JAVA_HOME" ]; then exit 1; fi')
+    container.succeed("antlr")
+  '';
+}
