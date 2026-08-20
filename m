From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/i2pd: add yggdrasil configuration test
Date: Thu, 20 Aug 2026 07:53:28 +0000
Message-ID: <554625.patch.5fb3a6acad12@nixpkgs.nixlore.dev>
In-Reply-To: <554625@nixpkgs.nixlore.dev>
References: <554625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554625/commits/5fb3a6acad12aff5112e834663ec9b4768c3198b
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/i2pd.nix | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/nixos/tests/i2pd.nix b/nixos/tests/i2pd.nix
index 663290df05fe..ed21104c0cbd 100644
--- a/nixos/tests/i2pd.nix
+++ b/nixos/tests/i2pd.nix
@@ -136,6 +136,38 @@
           };
         };
       };
+
+    yggdrasilCheck = {
+      services = {
+        yggdrasil = {
+          enable = true;
+          settings.MulticastInterfaces = [ ];
+        };
+
+        i2pd = {
+          enable = true;
+          settings = {
+            loglevel = "info";
+            netid = 77;
+            reseed.urls = "";
+            reseed.yggurls = "";
+            httpproxy.enabled = false;
+            socksproxy.enabled = false;
+
+            ipv4 = false;
+            ipv6 = false;
+            ntcp2.enabled = false;
+            ssu2.enabled = false;
+            meshnets.yggdrasil = true;
+
+            shareddest.inbound.length = 0;
+            shareddest.outbound.length = 0;
+            exploratory.inbound.length = 0;
+            exploratory.outbound.length = 0;
+          };
+        };
+      };
+    };
   };
 
   testScript =
@@ -147,9 +179,12 @@
       server.wait_for_unit("i2pd.service")
       client.wait_for_unit("i2pd.service")
       router.wait_for_unit("i2pd.service")
+      yggdrasilCheck.wait_for_unit("yggdrasil.service")
+      yggdrasilCheck.wait_for_unit("i2pd.service")
       server.wait_for_file("/var/lib/i2pd/router.info")
       client.wait_for_file("/var/lib/i2pd/router.info")
       router.wait_for_file("/var/lib/i2pd/router.info")
+      yggdrasilCheck.wait_for_file("/var/lib/i2pd/router.info")
 
       with subtest("Exchange router info"):
           server.wait_until_succeeds(
