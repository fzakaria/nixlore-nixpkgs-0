From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/48] nixos/modules/system/boot/kernel_config: refactor freeform and optional types
Date: Tue, 30 Sep 2025 17:03:10 +0000
Message-ID: <447536.patch.af391d4912ae@nixpkgs.nixlore.dev>
In-Reply-To: <447536@nixpkgs.nixlore.dev>
References: <447536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447536/commits/af391d4912aedec2be45dbf61b8d8a9af35e2972
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel_config.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/system/boot/kernel_config.nix b/nixos/modules/system/boot/kernel_config.nix
index 8ca9c96006a4..d9cb94f64083 100644
--- a/nixos/modules/system/boot/kernel_config.nix
+++ b/nixos/modules/system/boot/kernel_config.nix
@@ -29,9 +29,13 @@ let
       };
 
       freeform = mkOption {
-        type = types.nullOr types.str // {
-          merge = mergeEqualOption;
-        };
+        type = types.nullOr (
+          types.str.extend (
+            final: prev: {
+              merge = mergeEqualOption;
+            }
+          )
+        );
         default = null;
         example = ''MMC_BLOCK_MINORS.freeform = "32";'';
         description = ''
@@ -40,9 +44,11 @@ let
       };
 
       optional = mkOption {
-        type = types.bool // {
-          merge = mergeFalseByDefault;
-        };
+        type = types.bool.extend (
+          final: prev: {
+            merge = mergeFalseByDefault;
+          }
+        );
         default = false;
         description = ''
           Whether option should generate a failure when unused.
