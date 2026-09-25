From: "y0usaf" <74448287+y0usaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.nixConf: deduplicate list values
Date: Fri, 25 Sep 2026 14:54:10 +0000
Message-ID: <566881.patch.a2d445fc2817@nixpkgs.nixlore.dev>
In-Reply-To: <566881@nixpkgs.nixlore.dev>
References: <566881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566881/commits/a2d445fc28177ca7df500e8137ac17786ff80272
X-GitHub-Login: y0usaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

List values currently fall through to `isConvertibleWithToString` and
are rendered with `toString`, so duplicates end up in nix.conf. This is
easy to hit through the NixOS module: `nix.nix` sets
`trusted-users = [ "root" ]` and `substituters = mkAfter [
"https://cache.nixos.org/" ]` in its config block, so a user setting
`trusted-users = [ "root" "alice" ]` gets `trusted-users = root root alice`.

Handle lists explicitly and drop duplicates with `lib.unique`, which
keeps first-occurrence order, so ordered settings like `substituters`
keep their meaning. Duplicates have no effect in the nix.conf settings
that take lists, so this only changes the rendered file.
---
 pkgs/pkgs-lib/formats/nix-conf/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/pkgs-lib/formats/nix-conf/default.nix b/pkgs/pkgs-lib/formats/nix-conf/default.nix
index 188eeba06a0b..c96933d56473 100644
--- a/pkgs/pkgs-lib/formats/nix-conf/default.nix
+++ b/pkgs/pkgs-lib/formats/nix-conf/default.nix
@@ -13,11 +13,13 @@ let
     isDerivation
     isFloat
     isInt
+    isList
     isString
     mapAttrsToList
     optionalString
     strings
     types
+    unique
     versionAtLeast
     ;
   inherit (lib.generators)
@@ -63,6 +65,7 @@ in
       generate =
         let
           # note that list type has been omitted here as the separator varies, see `nix.settings.*`
+          # lists that do reach here are space-separated; duplicates are dropped, keeping first-occurrence order
           mkValueString =
             v:
             if v == null then
@@ -73,6 +76,8 @@ in
               boolToString v
             else if isFloat v then
               strings.floatToString v
+            else if isList v then
+              toString (unique v)
             else if isDerivation v then
               toString v
             else if builtins.isPath v then
