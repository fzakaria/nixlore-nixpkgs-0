From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/garage: test web admin UI
Date: Fri, 27 Nov 2026 19:44:53 +0000
Message-ID: <594323.patch.a24a828bfa4d@nixpkgs.nixlore.dev>
In-Reply-To: <594323@nixpkgs.nixlore.dev>
References: <594323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594323/commits/a24a828bfa4d554f97ac45b3fa6fee050ebb839c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
(cherry picked from commit 56a80b880fbae1d60b88b3ecccae4982ed5e3ee1)
---
 nixos/tests/garage/basic.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/tests/garage/basic.nix b/nixos/tests/garage/basic.nix
index 67b52c9a8c4a..2142afb76571 100644
--- a/nixos/tests/garage/basic.nix
+++ b/nixos/tests/garage/basic.nix
@@ -15,6 +15,7 @@
           {
             replication_factor = 1;
             consistency_mode = "consistent";
+            admin.api_bind_addr = "[::1]:3903";
           }
         else
           {
@@ -36,5 +37,11 @@
         # Now Garage is operational.
         test_bucket_writes(single_node)
         test_bucket_over_http(single_node)
+
+      ${lib.optionalString (lib.versionAtLeast package.version "2.6") ''
+        with subtest("Garage serves the web admin UI"):
+          single_node.wait_for_open_port(3903, "::1")
+          assert "<title>Garage Web Admin</title>" in single_node.succeed("curl -fsSL http://[::1]:3903/")
+      ''}
     '';
 }
