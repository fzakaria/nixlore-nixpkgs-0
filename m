From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] pkgs.formats.ini: rename list coercion helper
Date: Sun, 07 Jun 2026 12:52:11 +0000
Message-ID: <529122.patch.3198ae073a62@nixpkgs.nixlore.dev>
In-Reply-To: <529122@nixpkgs.nixlore.dev>
References: <529122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529122/commits/3198ae073a62c8e7565e62d0117a8926e88fc9ef
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It coerces lists, it doesn't turn other attributes into lists.
---
 pkgs/pkgs-lib/formats.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 3d0f800873d2..72586dca934d 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -250,7 +250,7 @@ optionalAttrs allowAliases aliases
             description = "section of an INI file (attrs of " + atom.description + ")";
           };
 
-        maybeToList =
+        maybeCoerceList =
           listToValue:
           if listToValue != null then
             mapAttrs (key: val: if isList val then listToValue val else val)
@@ -291,7 +291,7 @@ optionalAttrs allowAliases aliases
             generate =
               name: value:
               pipe value [
-                (mapAttrs (_: maybeToList listToValue))
+                (mapAttrs (_: maybeCoerceList listToValue))
                 (toINI (removeAttrs args ignoredArgs))
                 (pkgs.writeText name)
               ];
@@ -342,8 +342,8 @@ optionalAttrs allowAliases aliases
               }:
               pkgs.writeText name (
                 toINIWithGlobalSection (removeAttrs args ignoredArgs) {
-                  globalSection = maybeToList listToValue globalSection;
-                  sections = mapAttrs (_: maybeToList listToValue) sections;
+                  globalSection = maybeCoerceList listToValue globalSection;
+                  sections = mapAttrs (_: maybeCoerceList listToValue) sections;
                 }
               );
           };
