From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: Remove length limit for users and groups
Date: Fri, 24 Apr 2026 13:25:32 +0000
Message-ID: <513075.patch.af7e847947c5@nixpkgs.nixlore.dev>
In-Reply-To: <513075@nixpkgs.nixlore.dev>
References: <513075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513075/commits/af7e847947c52eb79fbb2aff767a3a9eba3b9801
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally introduced by https://github.com/NixOS/nixpkgs/pull/36556.
The referenced systemd implementation back then did in fact return invalid in this
case. This has been fixed though: https://github.com/systemd/systemd/blob/79862d3/src/basic/user-util.c#L789
In relaxed mode (which is used a lot of the time), this is now allowed.
Having a strict denial in NixOS isn't necessary anymore imo.
---
 nixos/modules/config/users-groups.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 461c219ee807..0ec1a07da3b0 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -11,10 +11,8 @@ let
     any
     attrNames
     attrValues
-    boolToString
     concatMap
     concatMapStringsSep
-    concatStrings
     elem
     filter
     filterAttrs
@@ -39,12 +37,9 @@ let
     mkRenamedOptionModule
     optional
     optionals
-    sort
     stringAfter
-    stringLength
     trace
     types
-    versionOlder
     xor
     ;
 
@@ -147,12 +142,6 @@ let
 
         name = mkOption {
           type = types.passwdEntry types.str;
-          apply =
-            x:
-            assert (
-              stringLength x < 32 || abort "Username '${x}' is longer than 31 characters which is not allowed!"
-            );
-            x;
           description = ''
             The name of the user account. If undefined, the name of the
             attribute set will be used.
@@ -210,12 +199,6 @@ let
 
         group = mkOption {
           type = types.str;
-          apply =
-            x:
-            assert (
-              stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"
-            );
-            x;
           default = "";
           description = "The user's primary group.";
         };
