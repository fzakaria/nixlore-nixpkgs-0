From: "Taeer Bar-Yam" <taeer@bar-yam.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/redmine: add test for restarting the service
Date: Sat, 24 Jan 2026 16:44:21 +0000
Message-ID: <483401.patch.46a03af37124@nixpkgs.nixlore.dev>
In-Reply-To: <483401@nixpkgs.nixlore.dev>
References: <483401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483401/commits/46a03af37124f709ebc29ce8d279d37c7eb40b69
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a4a9bc3cf1e20969254f2669fd5571b2442e5d36)
---
 nixos/tests/redmine.nix | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/nixos/tests/redmine.nix b/nixos/tests/redmine.nix
index dd1af128b386..1d87c18d8cb3 100644
--- a/nixos/tests/redmine.nix
+++ b/nixos/tests/redmine.nix
@@ -46,4 +46,30 @@ in
     name = "pgsql";
     type = "postgresql";
   };
+
+  restart = makeTest {
+    name = "redmine-restart";
+    nodes.machine =
+      { config, pkgs, ... }:
+      {
+        services.redmine = {
+          enable = true;
+          package = pkgs.redmine;
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("redmine.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://localhost:3000/")
+
+      machine.systemctl("stop redmine.service")
+      machine.systemctl("start redmine.service")
+
+      machine.wait_for_unit("redmine.service")
+      machine.wait_for_open_port(3000)
+      machine.succeed("curl --fail http://localhost:3000/")
+    '';
+  };
 }
