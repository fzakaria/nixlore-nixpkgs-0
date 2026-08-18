From: "Alec Lang" <lostlang@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/adguardhome: preserve HTTP settings
Date: Tue, 18 Aug 2026 20:54:43 +0000
Message-ID: <554062.patch.fc61c2924ea8@nixpkgs.nixlore.dev>
In-Reply-To: <554062@nixpkgs.nixlore.dev>
References: <554062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554062/commits/fc61c2924ea83ecb84fd1c6dd12ab4ad587cb0cc
X-GitHub-Login: lostlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Merge the generated HTTP address into the existing http attribute set so nested declarative settings are not discarded by the top-level shallow merge.

Add regression coverage for preserving the DoH insecure setting in the generated configuration.

Assisted-by: Codex (GPT-5)
---
 nixos/modules/services/networking/adguardhome.nix |  4 +++-
 nixos/tests/adguardhome.nix                       | 15 +++++++++++++--
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/adguardhome.nix b/nixos/modules/services/networking/adguardhome.nix
index caab4ba0c953..4f819788d664 100644
--- a/nixos/modules/services/networking/adguardhome.nix
+++ b/nixos/modules/services/networking/adguardhome.nix
@@ -29,7 +29,9 @@ let
           }
         else
           {
-            http.address = "${cfg.host}:${toString cfg.port}";
+            http = (cfg.settings.http or { }) // {
+              address = "${cfg.host}:${toString cfg.port}";
+            };
           }
       )
     else
diff --git a/nixos/tests/adguardhome.nix b/nixos/tests/adguardhome.nix
index 48bed55e3187..89048fd987a3 100644
--- a/nixos/tests/adguardhome.nix
+++ b/nixos/tests/adguardhome.nix
@@ -26,8 +26,13 @@
       services.adguardhome = {
         enable = true;
 
+        host = "127.0.0.1";
         mutableSettings = false;
-        settings.dns.bootstrap_dns = [ "127.0.0.1" ];
+        port = 43074;
+        settings = {
+          dns.bootstrap_dns = [ "127.0.0.1" ];
+          http.doh.insecure_enabled = true;
+        };
       };
     };
 
@@ -125,7 +130,13 @@
     with subtest("Declarative config test, DNS will be reachable"):
       declarativeConf.wait_for_unit("adguardhome.service")
       declarativeConf.wait_for_open_port(53)
-      declarativeConf.wait_for_open_port(3000)
+      declarativeConf.wait_for_open_port(43074)
+      declarativeConf.succeed(
+          "grep -qFx '  address: 127.0.0.1:43074' /var/lib/AdGuardHome/AdGuardHome.yaml"
+      )
+      declarativeConf.succeed(
+          "grep -qFx '    insecure_enabled: true' /var/lib/AdGuardHome/AdGuardHome.yaml"
+      )
 
     with subtest("Mixed config test, check whether merging works"):
       mixedConf.wait_for_unit("adguardhome.service")
