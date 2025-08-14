From: "Devin Droddy" <devin@justdeeevin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/recyclarr: fix `configuration` example to use new intance attrset format
Date: Thu, 14 Aug 2025 05:27:04 +0000
Message-ID: <433561.patch.6f6f7b7620ec@nixpkgs.nixlore.dev>
In-Reply-To: <433561@nixpkgs.nixlore.dev>
References: <433561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433561/commits/6f6f7b7620ecefb46c21c64f71ba493800ea4a15
X-GitHub-Login: justDeeevin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/recyclarr.nix | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/misc/recyclarr.nix b/nixos/modules/services/misc/recyclarr.nix
index ee3685e8a42c..49af65ff0610 100644
--- a/nixos/modules/services/misc/recyclarr.nix
+++ b/nixos/modules/services/misc/recyclarr.nix
@@ -22,24 +22,22 @@ in
       type = format.type;
       default = { };
       example = {
-        sonarr = [
-          {
-            instance_name = "main";
+        sonarr = {
+          main = {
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
+          main = {
             base_url = "http://localhost:7878";
             api_key = {
               _secret = "/run/credentials/recyclarr.service/radarr-api_key";
             };
-          }
-        ];
+          };
+        };
       };
       description = ''
         Recyclarr YAML configuration as a Nix attribute set.
