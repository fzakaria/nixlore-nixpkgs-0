From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.prometheus-exporters.ipmi: set maintainers to freeipmi
Date: Tue, 22 Sep 2026 03:26:43 +0000
Message-ID: <565712.patch.bc85ce8c6a57@nixpkgs.nixlore.dev>
In-Reply-To: <565712@nixpkgs.nixlore.dev>
References: <565712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565712/commits/bc85ce8c6a5704fb75cc7cee73bb27aa82c9a25e
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus-exporters.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
index 527f96ef6408..3a87fe348c9d 100644
--- a/nixos/tests/prometheus-exporters.nix
+++ b/nixos/tests/prometheus-exporters.nix
@@ -18,6 +18,9 @@ let
     *  `metricProvider` (optional)
     *    this attribute contains additional machine config
     *
+    *  `maintainers` (optional)
+    *    maintainers for this test
+    *
     *  `nodeName` (optional)
     *    override an incompatible testnode name
     *
@@ -596,8 +599,9 @@ let
       };
 
     ipmi =
-      { ... }:
+      { pkgs, ... }:
       {
+        maintainers = pkgs.freeipmi.meta.maintainers;
         exporterConfig = {
           enable = true;
         };
@@ -2253,7 +2257,7 @@ lib.mapAttrs (
         )}
       '';
 
-      meta.maintainers = [ ];
+      meta.maintainers = testConfig.maintainers or [ ];
     }
   ))
 ) exporterTests
