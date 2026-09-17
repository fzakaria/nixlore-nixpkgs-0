From: "Thomas" <thomas.erents@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-agent2-plugin-postgresql: 7.4.13 -> 7.4.14, use finalAttrs
Date: Thu, 17 Sep 2026 20:28:39 +0000
Message-ID: <564328.patch.601829a5c125@nixpkgs.nixlore.dev>
In-Reply-To: <564328@nixpkgs.nixlore.dev>
References: <564328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564328/commits/601829a5c125e8ec9f9debf2e6d1f1ea5dbf77d9
X-GitHub-Login: thelolcoder2007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../zabbix-agent2-plugin-postgresql/package.nix   | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
index 2b94c04c616b..938cbf8e9889 100644
--- a/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
+++ b/pkgs/by-name/za/zabbix-agent2-plugin-postgresql/package.nix
@@ -4,13 +4,13 @@
   fetchurl,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "zabbix-agent2-plugin-postgresql";
-  version = "7.4.13";
+  version = "7.4.14";
 
   src = fetchurl {
-    url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/postgresql/zabbix-agent2-plugin-postgresql-${version}.tar.gz";
-    hash = "sha256-GZIyuSjfDTOM5FP0Yz+MBu74L742PDiVtjltQMmY5uQ=";
+    url = "https://cdn.zabbix.com/zabbix-agent2-plugins/sources/postgresql/zabbix-agent2-plugin-postgresql-${finalAttrs.version}.tar.gz";
+    hash = "sha256-H+WwJ9RrITeWKErMW+vcEG/Z2rAjbznVg/dK3ZM7j0I=";
   };
 
   vendorHash = null;
@@ -20,8 +20,11 @@ buildGoModule rec {
     mainProgram = "postgresql";
     homepage = "https://www.zabbix.com/integrations/postgresql";
     license =
-      if (lib.versions.major version >= "7") then lib.licenses.agpl3Only else lib.licenses.gpl2Plus;
+      if (lib.versions.major finalAttrs.version >= "7") then
+        lib.licenses.agpl3Only
+      else
+        lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ gador ];
     platforms = lib.platforms.linux;
   };
-}
+})
