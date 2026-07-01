From: "MrQubo" <jakub.jakub.nowak@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-flakes: Accept URL-like flakerefs in nix.registry options
Date: Wed, 01 Jul 2026 12:08:30 +0000
Message-ID: <537397.patch.24cf197e3f21@nixpkgs.nixlore.dev>
In-Reply-To: <537397@nixpkgs.nixlore.dev>
References: <537397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537397/commits/24cf197e3f2199a1787ba74b00ba19d8d446a4ba
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Options `nix.registry.<name>.to` and `nix.registry.<name>.from` only
accepted Attribute set representation as described by man nix3-flake(1).
---
 nixos/modules/config/nix-flakes.nix | 40 ++++++++++++++++++++---------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/config/nix-flakes.nix b/nixos/modules/config/nix-flakes.nix
index 1a7b2724b486..3520d756707e 100644
--- a/nixos/modules/config/nix-flakes.nix
+++ b/nixos/modules/config/nix-flakes.nix
@@ -15,14 +15,13 @@ let
     mkIf
     mkOption
     types
+    isString
+    isPath
+    parseFlakeRef
     ;
 
   cfg = config.nix;
 
-  flakeRefFormat = ''
-    The format of flake references is described in {manpage}`nix3-flake(1)`.
-  '';
-
 in
 {
   options = {
@@ -40,12 +39,31 @@ in
                   path
                   package
                 ]);
+              referenceType = types.oneOf [
+                types.path
+                types.str
+                referenceAttrs
+              ];
+              maybeParseFlakeRef =
+                x:
+                if isPath x then
+                  {
+                    type = "path";
+                    path = x;
+                  }
+                else if isString x then
+                  parseFlakeRef x
+                else
+                  x;
+              flakeRefFormat = ''
+                The format of flake references is described in {manpage}`nix3-flake(1)`.
+              '';
             in
             { config, name, ... }:
             {
               options = {
                 from = mkOption {
-                  type = referenceAttrs;
+                  type = referenceType;
                   example = {
                     type = "indirect";
                     id = "nixpkgs";
@@ -55,24 +73,22 @@ in
 
                     ${flakeRefFormat}
                   '';
+                  apply = maybeParseFlakeRef;
                 };
                 to = mkOption {
-                  type = referenceAttrs;
-                  example = {
-                    type = "github";
-                    owner = "my-org";
-                    repo = "my-nixpkgs";
-                  };
+                  type = referenceType;
+                  example = "github:my-org/my-nixpkgs";
                   description = ''
                     The flake reference {option}`from` is rewritten to.
 
                     ${flakeRefFormat}
                   '';
+                  apply = maybeParseFlakeRef;
                 };
                 flake = mkOption {
                   type = types.nullOr types.attrs;
                   default = null;
-                  example = literalExpression "nixpkgs";
+                  example = literalExpression "inputs.nixpkgs";
                   description = ''
                     The flake input {option}`from` is rewritten to.
                   '';
