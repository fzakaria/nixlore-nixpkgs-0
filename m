From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/48] nixos/initrd: use hasAttrByPath for legacy option assertions
Date: Tue, 07 Apr 2026 21:43:13 +0000
Message-ID: <507740.patch.d201a33bbf57@nixpkgs.nixlore.dev>
In-Reply-To: <507740@nixpkgs.nixlore.dev>
References: <507740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507740/commits/d201a33bbf57a054a1ccd21f1f69c43e34a0ec8e
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In initrd.nix, legacy option assertions used map with throw "impossible"
as the attrByPath default, failing when the option path doesn't exist.
Replace map with concatMap + lib.optional (lib.hasAttrByPath ...) to
skip the assertion entirely for absent options — if the option isn't
defined, it can't be non-empty.
---
 nixos/modules/system/boot/systemd/initrd.nix | 24 ++++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
index 311bf9cc9aa1..debb6397bffa 100644
--- a/nixos/modules/system/boot/systemd/initrd.nix
+++ b/nixos/modules/system/boot/systemd/initrd.nix
@@ -471,16 +471,20 @@ in
       let
         obsoleteOpt =
           opts: msgFn:
-          lib.flip map opts (opt: {
-            assertion = lib.attrByPath opt (throw "impossible") config.boot.initrd == "";
-            message = ''
-              ${msgFn (lib.concatStringsSep "." opt)}
-                  Definitions:
-              ${lib.concatMapStringsSep "\n" ({ file, ... }: "    - ${file}")
-                (lib.attrByPath opt (throw "impossible") options.boot.initrd).definitionsWithLocations
-              }
-            '';
-          });
+          lib.flip lib.concatMap opts (
+            opt:
+            # Only assert if the option actually exists (it may not with minimal modules)
+            lib.optional (lib.hasAttrByPath opt config.boot.initrd) {
+              assertion = lib.attrByPath opt "" config.boot.initrd == "";
+              message = ''
+                ${msgFn (lib.concatStringsSep "." opt)}
+                    Definitions:
+                ${lib.concatMapStringsSep "\n" ({ file, ... }: "    - ${file}")
+                  (lib.attrByPath opt (throw "impossible") options.boot.initrd).definitionsWithLocations
+                }
+              '';
+            }
+          );
       in
       [
         {
