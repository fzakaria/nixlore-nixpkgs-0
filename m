From: "Micash" <70768913+micash545@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix httpFileShare options indent
Date: Sat, 04 Apr 2026 21:57:27 +0000
Message-ID: <506763.patch.d3cda3093310@nixpkgs.nixlore.dev>
In-Reply-To: <506763@nixpkgs.nixlore.dev>
References: <506763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506763/commits/d3cda30933104cd34d8dad74d86f572bee53f6d0
X-GitHub-Login: micash545
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/prosody.nix | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
index 28b8a06c2271..b1cda640bae9 100644
--- a/nixos/modules/services/networking/prosody.nix
+++ b/nixos/modules/services/networking/prosody.nix
@@ -605,20 +605,20 @@ let
       ${lib.optionalString (cfg.httpFileShare != null) ''
         Component ${toLua cfg.httpFileShare.domain} "http_file_share"
           modules_disabled = { "s2s" }
-        ${lib.optionalString (cfg.httpFileShare.http_host != null) ''
-          http_host = "${cfg.httpFileShare.http_host}"
-        ''}
-        ${lib.optionalString (cfg.httpFileShare.http_external_url != null) ''
-          http_external_url = "${cfg.httpFileShare.http_external_url}"
-        ''}
-        ${settingsToLua "  http_file_share_" (
-          cfg.httpFileShare
-          // {
-            domain = null;
-            http_host = null;
-            http_external_url = null;
-          }
-        )}
+          ${lib.optionalString (cfg.httpFileShare.http_host != null) ''
+            http_host = "${cfg.httpFileShare.http_host}"
+          ''}
+          ${lib.optionalString (cfg.httpFileShare.http_external_url != null) ''
+            http_external_url = "${cfg.httpFileShare.http_external_url}"
+          ''}
+          ${settingsToLua "  http_file_share_" (
+            cfg.httpFileShare
+            // {
+              domain = null;
+              http_host = null;
+              http_external_url = null;
+            }
+          )}
       ''}
 
       ${lib.concatStringsSep "\n" (
