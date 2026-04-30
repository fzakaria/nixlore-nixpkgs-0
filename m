From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] lib.callPackageWith: use custom version of filterAttrs
Date: Thu, 30 Apr 2026 17:40:17 +0000
Message-ID: <515116.patch.54cbe35bf9b3@nixpkgs.nixlore.dev>
In-Reply-To: <515116@nixpkgs.nixlore.dev>
References: <515116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515116/commits/54cbe35bf9b3513d5789c76a9be9a448bed24d2c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids a double-negation and passing the name every time.
---
 lib/customisation.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 2cce885dde6f..9ce5f1eece3e 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -19,7 +19,6 @@ let
     sortOn
     take
     length
-    filterAttrs
     head
     pipe
     isDerivation
@@ -265,6 +264,7 @@ rec {
   */
   callPackageWith =
     let
+      filterTrueAttrs = set: removeAttrs set (filter (name: set.${name}) (attrNames set));
       makeErrorMessage =
         autoArgs: fn: args: fargs: arg:
         let
@@ -311,7 +311,7 @@ rec {
       # wouldn't be passed to it
       missingArgs =
         # Filter out arguments that have a default value
-        filterAttrs (name: value: !value)
+        filterTrueAttrs
           # Filter out arguments that would be passed
           (removeAttrs fargs (attrNames allArgs));
 
