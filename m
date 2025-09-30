From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/48] nixos/modules/services/display-managers/default: refactor defaultSession type
Date: Tue, 30 Sep 2025 17:03:05 +0000
Message-ID: <447536.patch.794ce6f5957c@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/794ce6f5957c3ad9898d498459861c190790a463
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/display-managers/default.nix     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/display-managers/default.nix b/nixos/modules/services/display-managers/default.nix
index 800a10f17d80..e906e37787bf 100644
--- a/nixos/modules/services/display-managers/default.nix
+++ b/nixos/modules/services/display-managers/default.nix
@@ -120,16 +120,20 @@ in
       };
 
       defaultSession = lib.mkOption {
-        type = lib.types.nullOr lib.types.str // {
-          description = "session name";
-          check =
-            d:
-            lib.assertMsg (d != null -> (lib.types.str.check d && lib.elem d cfg.sessionData.sessionNames)) ''
-              Default graphical session, '${d}', not found.
-              Valid names for 'services.displayManager.defaultSession' are:
-                ${lib.concatStringsSep "\n  " cfg.sessionData.sessionNames}
-            '';
-        };
+        type = lib.types.nullOr (
+          lib.types.str.extend (
+            final: prev: {
+              description = "session name";
+              check =
+                d:
+                lib.assertMsg (d != null -> (prev.check d && lib.elem d cfg.sessionData.sessionNames)) ''
+                  Default graphical session, '${d}', not found.
+                  Valid names for 'services.displayManager.defaultSession' are:
+                    ${lib.concatStringsSep "\n  " cfg.sessionData.sessionNames}
+                '';
+            }
+          )
+        );
         default = null;
         example = "gnome";
         description = ''
