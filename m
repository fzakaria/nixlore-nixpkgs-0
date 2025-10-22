From: =?utf-8?q?Ramona_=C5=81uczkiewicz?= <ramona@luczkiewi.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: fix example configuration structure.
Date: Wed, 22 Oct 2025 17:10:24 +0000
Message-ID: <454610.patch.d469f742b538@nixpkgs.nixlore.dev>
In-Reply-To: <454610@nixpkgs.nixlore.dev>
References: <454610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454610/commits/d469f742b5386dc51745896ab99c4dd50ce5e0aa
X-GitHub-Login: ramonacat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This corrects the structure (the top-level `sonarr` and `radarr`
elements are attribute sets, with instance name being the key).
---
 nixos/modules/services/misc/recyclarr.nix | 25 ++++++++++++++---------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index ee3685e8a42c..0b8ef92e6ee4 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -22,24 +22,29 @@ in
       type = format.type;
       default = { };
       example = {
-        sonarr = [
-          {
+        sonarr = {
+          sonarr-main = {
             instance_name = "main";
             base_url = "http://localhost:8989";
             api_key = {
               _secret = "/run/credentials/recyclarr.service/sonarr-api_key";
             };
-          }
-        ];
-        radarr = [
-          {
-            instance_name = "main";
+          };
+        };
+        radarr = {
+          radarr-instance-1 = {
             base_url = "http://localhost:7878";
             api_key = {
-              _secret = "/run/credentials/recyclarr.service/radarr-api_key";
+              _secret = "/run/credentials/recyclarr.service/radarr-localhost-api_key";
             };
-          }
-        ];
+          };
+          radarr-instance-2 = {
+            base_url = "http://otherhost:7878";
+            api_key = {
+              _secret = "/run/credentials/recyclarr.service/radarr-otherhost-api_key";
+            };
+          };
+        };
       };
       description = ''
         Recyclarr YAML configuration as a Nix attribute set.
