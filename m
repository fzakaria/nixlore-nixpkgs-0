From: "Pascal Dietrich" <cameo007@mintux.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] nixos/bulwark: repair custom plugin example
Date: Fri, 16 Oct 2026 17:47:20 +0000
Message-ID: <574920.patch.8bc1d8cf8a37@nixpkgs.nixlore.dev>
In-Reply-To: <574920@nixpkgs.nixlore.dev>
References: <574920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574920/commits/8bc1d8cf8a3710c9fc9f28349d0bce35f6f15585
X-GitHub-Login: Cameo007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/bulwark.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/web-apps/bulwark.nix b/nixos/modules/services/web-apps/bulwark.nix
index 0522040aaaff..cb01378df5d7 100644
--- a/nixos/modules/services/web-apps/bulwark.nix
+++ b/nixos/modules/services/web-apps/bulwark.nix
@@ -646,11 +646,16 @@ in
           }
         ] ++ [
           {
-            package = mkBulwarkPlugin {
-              name = "gravatar";
+            package = mkBulwarkPlugin (finalAttrs: {
+              pname = "gravatar";
               version = "1.3.1";
-              hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
-            };
+              src = fetchzip {
+                url = "https://extensions.bulwarkmail.org/api/v1/bundle/$${finalAttrs.pname}/$${finalAttrs.version}";
+                hash = "sha256-Rz+xgBw4mfQcdGvQnPLrrW5i4nDQYwMt5Y37gZ2WxyE=";
+                extension = "zip";
+                stripRoot = false;
+              };
+            });
           }
         ]
       '';
