From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixosTests.bluesky-pds: rename from nixosTests.pds
Date: Mon, 18 Aug 2025 23:22:57 +0000
Message-ID: <434864.patch.06ec782dbae9@nixpkgs.nixlore.dev>
In-Reply-To: <434864@nixpkgs.nixlore.dev>
References: <434864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434864/commits/06ec782dbae9c2f5ae13fe3c0130fe60b03e1c9b
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix   |  2 +-
 nixos/tests/bluesky-pds.nix | 27 +++++++++++++++++++++++++++
 nixos/tests/pds.nix         | 27 ---------------------------
 3 files changed, 28 insertions(+), 28 deletions(-)
 create mode 100644 nixos/tests/bluesky-pds.nix
 delete mode 100644 nixos/tests/pds.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index e8794f0cd502..2b16b4e8111c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -276,6 +276,7 @@ in
   blint = runTest ./blint.nix;
   blockbook-frontend = runTest ./blockbook-frontend.nix;
   blocky = runTest ./blocky.nix;
+  bluesky-pds = runTest ./bluesky-pds.nix;
   bookstack = runTest ./bookstack.nix;
   boot = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./boot.nix { };
   bootspec = handleTestOn [ "x86_64-linux" ] ./bootspec.nix { };
@@ -1150,7 +1151,6 @@ in
   parsedmarc = handleTest ./parsedmarc { };
   password-option-override-ordering = runTest ./password-option-override-ordering.nix;
   pdns-recursor = runTest ./pdns-recursor.nix;
-  pds = runTest ./pds.nix;
   peerflix = runTest ./peerflix.nix;
   peering-manager = runTest ./web-apps/peering-manager.nix;
   peertube = handleTestOn [ "x86_64-linux" ] ./web-apps/peertube.nix { };
diff --git a/nixos/tests/bluesky-pds.nix b/nixos/tests/bluesky-pds.nix
new file mode 100644
index 000000000000..b74c74955f54
--- /dev/null
+++ b/nixos/tests/bluesky-pds.nix
@@ -0,0 +1,27 @@
+{ lib, ... }:
+{
+  name = "PDS";
+
+  nodes.machine = {
+    services.bluesky-pds = {
+      enable = true;
+      settings = {
+        PDS_PORT = 3000;
+        PDS_HOSTNAME = "example.com";
+
+        # Snake oil testing credentials
+        PDS_JWT_SECRET = "7b93fee53be046bf59c27a32a0fb2069";
+        PDS_ADMIN_PASSWORD = "3a4077bc0d5f04eca945ef0509f7e809";
+        PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX = "ae4f5028d04c833ba630f29debd5ff80b7700e43e9f4bf70f729a88cd6a6ce35";
+      };
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("bluesky-pds.service")
+    machine.wait_for_open_port(3000)
+    machine.succeed("curl --fail http://localhost:3000")
+  '';
+
+  meta.maintainers = with lib.maintainers; [ t4ccer ];
+}
diff --git a/nixos/tests/pds.nix b/nixos/tests/pds.nix
deleted file mode 100644
index a07a2c1fcf72..000000000000
--- a/nixos/tests/pds.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib, ... }:
-{
-  name = "PDS";
-
-  nodes.machine = {
-    services.pds = {
-      enable = true;
-      settings = {
-        PDS_PORT = 3000;
-        PDS_HOSTNAME = "example.com";
-
-        # Snake oil testing credentials
-        PDS_JWT_SECRET = "7b93fee53be046bf59c27a32a0fb2069";
-        PDS_ADMIN_PASSWORD = "3a4077bc0d5f04eca945ef0509f7e809";
-        PDS_PLC_ROTATION_KEY_K256_PRIVATE_KEY_HEX = "ae4f5028d04c833ba630f29debd5ff80b7700e43e9f4bf70f729a88cd6a6ce35";
-      };
-    };
-  };
-
-  testScript = ''
-    machine.wait_for_unit("pds.service")
-    machine.wait_for_open_port(3000)
-    machine.succeed("curl --fail http://localhost:3000")
-  '';
-
-  meta.maintainers = with lib.maintainers; [ t4ccer ];
-}
