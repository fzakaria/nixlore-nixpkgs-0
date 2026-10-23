From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] nixos/sympa: use `pkgs.generatedFiles` for `settingsFile`
Date: Fri, 23 Oct 2026 14:13:13 +0000
Message-ID: <577887.patch.f032c0b8e646@nixpkgs.nixlore.dev>
In-Reply-To: <577887@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887/commits/f032c0b8e646036f885e6a6b5e98f0b65fb53e54
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The entries keep the `enable`, `text` and `source` options, and gain
`target`, which the module honors when it installs the files. The content
and the installed location of each file stay the same. The name of the
derivation of a generated file is now `sympa-<attribute name>`, with `/`
replaced by `-`, where it was `sympa-<base name>` before.

The module installs each file with a tmpfiles copy rule, because sympa does
not accept a symlink here, thus it does not use `toDirectory`.

`source` now takes the priority of `text`, through `mkDerivedConfig`,
where it took `mkDefault` before. A `text` that the user gives for a file
that this module defines thus replaces the default content, where the two
definitions conflicted before.

Assisted-by: Claude:claude-fable-5-1
---
 nixos/modules/services/mail/sympa.nix | 37 +++++----------------------
 1 file changed, 7 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index bf3af5af97ed..f8f4c50274e6 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -84,6 +84,9 @@ let
     [% list.name %][% return_path_suffix %]@[% list.domain %] sympabounce:[% list.name %]@[% list.domain %]
   '';
 
+  settingsFiles = pkgs.generatedFiles {
+    namePrefix = "sympa";
+  };
   enabledFiles = lib.filterAttrs (n: v: v.enable) cfg.settingsFile;
 in
 {
@@ -327,33 +330,7 @@ in
     };
 
     settingsFile = lib.mkOption {
-      type = attrsOf (
-        submodule (
-          { name, config, ... }:
-          {
-            options = {
-              enable = lib.mkOption {
-                type = bool;
-                default = true;
-                description = "Whether this file should be generated. This option allows specific files to be disabled.";
-              };
-              text = lib.mkOption {
-                default = null;
-                type = nullOr lines;
-                description = "Text of the file.";
-              };
-              source = lib.mkOption {
-                type = path;
-                description = "Path of the source file.";
-              };
-            };
-
-            config.source = lib.mkIf (config.text != null) (
-              lib.mkDefault (pkgs.writeText "sympa-${baseNameOf name}" config.text)
-            );
-          }
-        )
-      );
+      type = attrsOf settingsFiles.type;
       default = { };
       example = lib.literalExpression ''
         {
@@ -473,11 +450,11 @@ in
     #))
     ++ (lib.concatLists (
       lib.flip lib.mapAttrsToList enabledFiles (
-        k: v: [
+        _k: v: [
           # sympa doesn't handle symlinks well (e.g. fails to create locks)
           # force-copy instead
-          "R ${dataDir}/${k}              -    -       -        - -"
-          "C ${dataDir}/${k}              0700 ${user}  ${group} - ${v.source}"
+          "R ${dataDir}/${v.target}              -    -       -        - -"
+          "C ${dataDir}/${v.target}              0700 ${user}  ${group} - ${v.source}"
         ]
       )
     ));
