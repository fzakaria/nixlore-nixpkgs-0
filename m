From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] lib.cli: use partially applied mkValueStringDefault
Date: Sun, 21 Jun 2026 20:23:21 +0000
Message-ID: <534026.patch.a023145c7091@nixpkgs.nixlore.dev>
In-Reply-To: <534026@nixpkgs.nixlore.dev>
References: <534026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534026/commits/a023145c7091b63894736bb5cfc7475c2fd8359c
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/cli.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/lib/cli.nix b/lib/cli.nix
index 9995a062fad9..6edc207c6dfa 100644
--- a/lib/cli.nix
+++ b/lib/cli.nix
@@ -14,6 +14,7 @@ let
     warnIf
     ;
   inherit (lib.generators) mkValueStringDefault;
+  mkValueString = mkValueStringDefault { };
 in
 rec {
   /**
@@ -148,10 +149,10 @@ rec {
             else if optionValueSeparator == null then
               [
                 (mkOptionName k)
-                (mkValueStringDefault { } v)
+                (mkValueString v)
               ]
             else
-              [ "${mkOptionName k}${optionValueSeparator}${mkValueStringDefault { } v}" ],
+              [ "${mkOptionName k}${optionValueSeparator}${mkValueString v}" ],
 
           optionValueSeparator ? null,
         }:
@@ -241,7 +242,7 @@ rec {
     {
       isLong ? optionName: stringLength optionName > 1,
       explicitBool ? false,
-      formatArg ? mkValueStringDefault { },
+      formatArg ? mkValueString,
     }:
     let
       optionFormat = optionName: {
@@ -450,7 +451,7 @@ rec {
           option,
           sep,
           explicitBool,
-          formatArg ? mkValueStringDefault { },
+          formatArg ? mkValueString,
         }:
         k: v:
         if v == null || (!explicitBool && v == false) then
