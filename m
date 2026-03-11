From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/shelfmark: init
Date: Wed, 11 Mar 2026 16:27:42 +0000
Message-ID: <498942.patch.e1df3ce76bd0@nixpkgs.nixlore.dev>
In-Reply-To: <498942@nixpkgs.nixlore.dev>
References: <498942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498942/commits/e1df3ce76bd07bb43ee5c1a92e620bf121b5d953
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Starts the service and checks that /api/health responds.
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/shelfmark.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+)
 create mode 100644 nixos/tests/shelfmark.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a6963a6ef6f4..badad067fe11 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1461,6 +1461,7 @@ in
   shadps4 = runTest ./shadps4.nix;
   sharkey = runTest ./web-apps/sharkey.nix;
   shattered-pixel-dungeon = runTest ./shattered-pixel-dungeon.nix;
+  shelfmark = runTest ./shelfmark.nix;
   shiori = runTest ./shiori.nix;
   shoko = import ./shoko.nix { inherit runTest; };
   signal-desktop = runTest ./signal-desktop.nix;
diff --git a/nixos/tests/shelfmark.nix b/nixos/tests/shelfmark.nix
new file mode 100644
index 000000000000..da91edce5f97
--- /dev/null
+++ b/nixos/tests/shelfmark.nix
@@ -0,0 +1,20 @@
+{ lib, ... }:
+{
+  name = "shelfmark";
+  meta.maintainers = with lib.maintainers; [ jamiemagee ];
+
+  nodes.machine = {
+    services.shelfmark = {
+      enable = true;
+      environment.FLASK_HOST = "0.0.0.0";
+    };
+  };
+
+  testScript = ''
+    machine.wait_for_unit("shelfmark.service")
+    machine.wait_for_open_port(8084)
+
+    with subtest("Health endpoint responds"):
+        machine.succeed("curl --fail http://localhost:8084/api/health")
+  '';
+}
