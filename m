From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.zeroclaw: init
Date: Sun, 15 Mar 2026 11:46:28 +0000
Message-ID: <500045.patch.36bd01658545@nixpkgs.nixlore.dev>
In-Reply-To: <500045@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045/commits/36bd016585459f6a7b273b3806b16a3aa69e10c9
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix            |  1 +
 nixos/tests/zeroclaw.nix             | 28 ++++++++++++++++++++++++++++
 pkgs/by-name/ze/zeroclaw/package.nix |  8 +++++++-
 3 files changed, 36 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/zeroclaw.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0e9ae55b4f16..1d160623dfc3 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1799,6 +1799,7 @@ in
   your_spotify = runTest ./your_spotify.nix;
   zammad = runTest ./zammad.nix;
   zenohd = runTest ./zenohd.nix;
+  zeroclaw = runTest ./zeroclaw.nix;
   zeronet-conservancy = runTest ./zeronet-conservancy.nix;
   zfs = handleTest ./zfs.nix { };
   zigbee2mqtt = runTest ./zigbee2mqtt.nix;
diff --git a/nixos/tests/zeroclaw.nix b/nixos/tests/zeroclaw.nix
new file mode 100644
index 000000000000..286f2a383e1d
--- /dev/null
+++ b/nixos/tests/zeroclaw.nix
@@ -0,0 +1,28 @@
+{
+  name = "zeroclaw";
+
+  nodes.machine = {
+    services.zeroclaw = {
+      enable = true;
+      settings = {
+        default_provider = "ollama";
+        default_model = "llama3.2";
+      };
+    };
+  };
+
+  testScript =
+    { nodes, ... }:
+    let
+      host = nodes.machine.services.zeroclaw.host;
+      port = nodes.machine.services.zeroclaw.port;
+    in
+    # python
+    ''
+      machine.wait_for_unit("zeroclaw.service")
+      machine.wait_for_open_port(${toString port})
+
+      response = machine.succeed("curl -sf http://${host}:${toString port}/")
+      assert "ZeroClaw" in response, f"Expected the ZeroClaw web interface to be served: {response}"
+    '';
+}
diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
index 2c7180130586..5ff23c86fb3e 100644
--- a/pkgs/by-name/ze/zeroclaw/package.nix
+++ b/pkgs/by-name/ze/zeroclaw/package.nix
@@ -10,6 +10,7 @@
   gitMinimal,
   versionCheckHook,
   nix-update-script,
+  nixosTests,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -57,7 +58,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests) zeroclaw;
+    };
+  };
 
   meta = {
     description = "Fast, small, and fully autonomous AI assistant infrastructure — deploy anywhere, swap anything";
