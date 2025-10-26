From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] fetchurl: move curlOpts warnings down to its value
Date: Sun, 26 Oct 2025 20:09:48 +0000
Message-ID: <455994.patch.089fab12e3e6@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994/commits/089fab12e3e6d83524f73709ef2be687bef54366
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 31 +++++++++++++++----------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index d524c760c1a3..8e26d02fe8b0 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -212,17 +212,6 @@ let
       "${lib.head mirrorList}${lib.elemAt mirrorSplit 1}";
 in
 
-assert
-  (lib.isList curlOpts)
-  -> lib.warn ''
-    fetchurl for ${toString (builtins.head urls_)}: curlOpts is a list (${
-      lib.generators.toPretty { multiline = false; } curlOpts
-    }), which is not supported anymore.
-    - If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
-      curlOpts = ${lib.strings.escapeNixString (toString curlOpts)};
-    - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
-      curlOptsList = [ ${lib.concatMapStringsSep " " lib.strings.escapeNixString curlOpts} ];'' true;
-
 stdenvNoCC.mkDerivation (
   (
     if (pname != "" && version != "") then
@@ -270,8 +259,26 @@ stdenvNoCC.mkDerivation (
 
     outputHashMode = if (recursiveHash || executable) then "recursive" else "flat";
 
-    inherit curlOpts;
+    curlOpts = lib.warnIf (lib.isList curlOpts) (
+      let
+        url = toString (builtins.head urls_);
+        curlOptsRepresentation = lib.generators.toPretty { multiline = false; } curlOpts;
+        curlOptsAsStringRepresentation = lib.strings.escapeNixString (toString curlOpts);
+        curlOptsListElementsRepresentation =
+          lib.concatMapStringsSep " " lib.strings.escapeNixString
+            curlOpts;
+      in
+      ''
+        fetchurl for ${url}: curlOpts is a list (${curlOptsRepresentation}), which is not supported anymore.
+        - If you wish to get the same effect as before, for elements with spaces (even if escaped) to expand to multiple curl arguments, use a string argument instead:
+          curlOpts = ${curlOptsAsStringRepresentation};
+        - If you wish for each list element to be passed as a separate curl argument, allowing arguments to contain spaces, use curlOptsList instead:
+          curlOptsList = [ ${curlOptsListElementsRepresentation} ];
+      ''
+    ) curlOpts;
+
     curlOptsList = lib.escapeShellArgs curlOptsList;
+
     inherit
       showURLs
       mirrorsFile
