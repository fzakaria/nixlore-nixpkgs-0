From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/wrappers: use types.record for security.wrappers.<name>
Date: Sun, 12 Apr 2026 07:41:56 +0000
Message-ID: <509197.patch.93a1f24c8317@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197/commits/93a1f24c8317157d7e3eccdc7052d4a307d6c9d0
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.wrappers entries are flat 9-field records whose only piece of
submodule logic is `program = name` as a default. A handful of these
exist on every NixOS system and they sit on the hot path of toplevel
evaluation (assertions, suid-sgid-wrappers script, system.checks).

Replacing the submodule with types.record removes the per-instance
module-system overhead (~1300 thunks / ~900 calls per wrapper) while
preserving the docs and the name-derived default via finalise.
---
 nixos/modules/security/wrappers/default.nix | 35 ++++++++++++---------
 1 file changed, 20 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
index 20177350a740..98cd0fed0777 100644
--- a/nixos/modules/security/wrappers/default.nix
+++ b/nixos/modules/security/wrappers/default.nix
@@ -50,34 +50,34 @@ let
     in
     lib.types.strMatching mode // { description = "file mode string"; };
 
-  wrapperType = lib.types.submodule (
-    { name, config, ... }:
-    {
-      options.enable = lib.mkOption {
+  wrapperType = lib.types.record {
+    declarations = [ ./default.nix ];
+    fields = {
+      enable = {
         type = lib.types.bool;
         default = true;
         description = "Whether to enable the wrapper.";
       };
-      options.source = lib.mkOption {
+      source = {
         type = lib.types.path;
         description = "The absolute path to the program to be wrapped.";
       };
-      options.program = lib.mkOption {
+      program = {
         type = with lib.types; nullOr str;
-        default = name;
+        defaultText = lib.literalExpression "‹name›";
         description = ''
           The name of the wrapper program. Defaults to the attribute name.
         '';
       };
-      options.owner = lib.mkOption {
+      owner = {
         type = lib.types.str;
         description = "The owner of the wrapper program.";
       };
-      options.group = lib.mkOption {
+      group = {
         type = lib.types.str;
         description = "The group of the wrapper program.";
       };
-      options.permissions = lib.mkOption {
+      permissions = {
         type = fileModeType;
         default = "u+rx,g+x,o+x";
         example = "a+rx";
@@ -86,7 +86,7 @@ let
           symbolic or numeric file mode understood by {command}`chmod`.
         '';
       };
-      options.capabilities = lib.mkOption {
+      capabilities = {
         type = lib.types.commas;
         default = "";
         description = ''
@@ -106,18 +106,23 @@ let
           :::
         '';
       };
-      options.setuid = lib.mkOption {
+      setuid = {
         type = lib.types.bool;
         default = false;
         description = "Whether to add the setuid bit the wrapper program.";
       };
-      options.setgid = lib.mkOption {
+      setgid = {
         type = lib.types.bool;
         default = false;
         description = "Whether to add the setgid bit the wrapper program.";
       };
-    }
-  );
+    };
+    finalise =
+      { name, ... }:
+      {
+        program = lib.mkOptionDefault name;
+      };
+  };
 
   ###### Activation script for the setcap wrappers
   mkSetcapProgram =
