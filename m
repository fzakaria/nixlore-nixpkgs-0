From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: fix boolean formatting in config file
Date: Fri, 20 Nov 2026 20:42:55 +0000
Message-ID: <590988.patch.28e62144e925@nixpkgs.nixlore.dev>
In-Reply-To: <590988@nixpkgs.nixlore.dev>
References: <590988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590988/commits/28e62144e9258654de47398126bd84f60f3fbde1
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/klipper.nix | 23 +++++++++++++++++------
 1 file changed, 17 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
index 55c5a91e63fd..45cf9ffd716f 100644
--- a/nixos/modules/services/misc/klipper.nix
+++ b/nixos/modules/services/misc/klipper.nix
@@ -16,12 +16,23 @@ let
         lib.concatMapStrings (s: "\n  ${lib.generators.mkValueStringDefault { } s}") l;
     mkKeyValue =
       key: value:
-      lib.generators.mkKeyValueDefault { } ":" key (
-        if builtins.isString value && lib.hasInfix "\n" value then
-          "\n  ${lib.replaceString "\n" "\n  " value}"
-        else
-          value
-      );
+      lib.generators.mkKeyValueDefault
+        {
+          mkValueString =
+            v:
+            if builtins.isBool v then
+              (if v then "True" else "False")
+            else
+              lib.generators.mkValueStringDefault { } v;
+        }
+        ":"
+        key
+        (
+          if builtins.isString value && lib.hasInfix "\n" value then
+            "\n  ${lib.replaceString "\n" "\n  " value}"
+          else
+            value
+        );
   };
   firmwareSubmodule = lib.types.submodule (
     { name, ... }@local:
