From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/adguardhome: add failing test with only the port set
Date: Mon, 28 Sep 2026 13:25:44 +0000
Message-ID: <567875.patch.61f8ce839497@nixpkgs.nixlore.dev>
In-Reply-To: <567875@nixpkgs.nixlore.dev>
References: <567875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567875/commits/61f8ce83949755b14a40ced6ddb4bf0f2038a650
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/adguardhome.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index ab115e5db564..1ca84419ba78 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -14,6 +14,14 @@
       };
     };
 
+    portOnlyConf = {
+      services.adguardhome = {
+        enable = true;
+
+        port = 12345;
+      };
+    };
+
     schemaVersionBefore23 = {
       services.adguardhome = {
         enable = true;
@@ -131,6 +139,10 @@
       emptyConf.wait_for_unit("adguardhome.service")
       emptyConf.wait_for_open_port(3000)
 
+    with subtest("Only setting the port"):
+      portOnlyConf.wait_for_unit("adguardhome.service")
+      portOnlyConf.wait_for_open_port(12345)
+
     with subtest("Default schema_version 23 config test"):
       schemaVersionBefore23.wait_for_unit("adguardhome.service")
       schemaVersionBefore23.wait_for_open_port(3000)
