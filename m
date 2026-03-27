From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/tests/bulwark: add bulwark test
Date: Fri, 27 Mar 2026 18:59:55 +0000
Message-ID: <504200.patch.67561da780e0@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200/commits/67561da780e0ea9e215121b7cd74a50d50f87fc5
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix           |  1 +
 nixos/tests/bulwark.nix             | 26 ++++++++++++++++++++++++++
 pkgs/by-name/bu/bulwark/package.nix |  8 +++++++-
 3 files changed, 34 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/bulwark.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index d1264176df3e..a63fd339dc81 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -320,6 +320,7 @@ in
   budgie = runTest ./budgie.nix;
   buildbot = runTest ./buildbot.nix;
   buildkite-agents = runTest ./buildkite-agents.nix;
+  bulwark = runTest ./bulwark.nix;
   c2fmzq = runTest ./c2fmzq.nix;
   caddy = runTest ./caddy.nix;
   cadvisor = runTestOn [ "x86_64-linux" ] ./cadvisor.nix;
diff --git a/nixos/tests/bulwark.nix b/nixos/tests/bulwark.nix
new file mode 100644
index 000000000000..bc19bacca7e4
--- /dev/null
+++ b/nixos/tests/bulwark.nix
@@ -0,0 +1,26 @@
+{ pkgs, ... }:
+{
+  name = "bulwark";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [
+      Cameo007
+    ];
+  };
+
+  nodes.machine = {
+    services.bulwark = {
+      enable = true;
+      settings.allowCustomJmapEndpoint = true;
+    };
+  };
+
+  testScript = ''
+    import json
+
+    machine.wait_for_unit("bulwark")
+    machine.wait_for_open_port(3000)
+
+    status = machine.succeed("curl -f http://localhost:3000/api/health")
+    assert json.loads(status)["status"] == "healthy", "The fetched config does not match"
+  '';
+}
diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
index 1db44e0a9de3..feefcad00e50 100644
--- a/pkgs/by-name/bu/bulwark/package.nix
+++ b/pkgs/by-name/bu/bulwark/package.nix
@@ -5,6 +5,7 @@
   google-fonts,
   nodejs,
   nix-update-script,
+  nixosTests,
 }:
 buildNpmPackage (finalAttrs: {
   pname = "bulwark";
@@ -68,7 +69,12 @@ buildNpmPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) bulwark;
+    };
+  };
 
   meta = {
     description = "Modern, self-hosted webmail client for Stalwart Mail Server";
