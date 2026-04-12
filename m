From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] nixos/tmpfiles: use types.record for systemd.tmpfiles.settings
Date: Sun, 12 Apr 2026 07:41:55 +0000
Message-ID: <509197.patch.2dbb89f8527f@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/2dbb89f8527f4e9448461357846fd4df469309a9
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The innermost per-rule attrset is a flat 6-field bag of strings that
is instantiated once per (config-name, path, tmpfiles-type) triple.
On a system that defines a few hundred tmpfiles rules the submodule
machinery (option allocation, type-merging, _module.args, freeform
handling) dominates the cost of evaluating these rules even though
none of its features are used here.

Switching to types.record drops ~1100 thunks / ~800 calls per rule
while keeping the option docs and the `type = name` default via
finalise.
---
 .../modules/system/boot/systemd/tmpfiles.nix  | 28 +++++++++++--------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
index 12eca48f945d..495478605014 100644
--- a/nixos/modules/system/boot/systemd/tmpfiles.nix
+++ b/nixos/modules/system/boot/systemd/tmpfiles.nix
@@ -47,12 +47,11 @@ let
     type = attrsWith' "config-name" (
       attrsWith' "path" (
         attrsWith' "tmpfiles-type" (
-          types.submodule (
-            { name, config, ... }:
-            {
-              options.type = mkOption {
+          types.record {
+            declarations = [ ./tmpfiles.nix ];
+            fields = {
+              type = {
                 type = types.str;
-                default = name;
                 defaultText = "‹tmpfiles-type›";
                 example = "d";
                 description = ''
@@ -66,7 +65,7 @@ let
                   {manpage}`tmpfiles.d(5)`
                 '';
               };
-              options.mode = mkOption {
+              mode = {
                 type = types.str;
                 default = "-";
                 example = "0755";
@@ -74,7 +73,7 @@ let
                   The file access mode to use when creating this file or directory.
                 '';
               };
-              options.user = mkOption {
+              user = {
                 type = types.str;
                 default = "-";
                 example = "root";
@@ -87,7 +86,7 @@ let
                   invokes systemd-tmpfiles is used.
                 '';
               };
-              options.group = mkOption {
+              group = {
                 type = types.str;
                 default = "-";
                 example = "root";
@@ -100,7 +99,7 @@ let
                   invokes systemd-tmpfiles is used.
                 '';
               };
-              options.age = mkOption {
+              age = {
                 type = types.str;
                 default = "-";
                 example = "10d";
@@ -113,7 +112,7 @@ let
                   If set to `"-"` no automatic clean-up is done.
                 '';
               };
-              options.argument = mkOption {
+              argument = {
                 type = types.str;
                 default = "";
                 example = "";
@@ -125,8 +124,13 @@ let
                   {manpage}`tmpfiles.d(5)`
                 '';
               };
-            }
-          )
+            };
+            finalise =
+              { name, ... }:
+              {
+                type = lib.mkOptionDefault name;
+              };
+          }
         )
       )
     );
