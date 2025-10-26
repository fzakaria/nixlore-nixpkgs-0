From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] fetchurl: don't treat empty-string name special
Date: Sun, 26 Oct 2025 20:09:55 +0000
Message-ID: <455994.patch.1ec0227cc062@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994/commits/1ec0227cc062251c36140ef1e7c37b1cd1b370f1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/default.nix | 42 ++++++++++---------------
 1 file changed, 16 insertions(+), 26 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index e528b70eb7a7..88e7bfaa7809 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -60,12 +60,6 @@ lib.extendMkDerivation {
     # Passed via passthru
     "url"
 
-    # Name-related attributes
-    # TODO(@ShamrockLee): Pass them.
-    "name"
-    "pname"
-    "version"
-
     # Hash attributes will be map to the corresponding outputHash*
     "hash"
     "sha1"
@@ -91,13 +85,13 @@ lib.extendMkDerivation {
       # Additional curl options needed for the download to succeed.
       curlOptsList ? [ ],
 
-      # Name of the file.  If empty, use the basename of `url' (or of the
-      # first element of `urls').
-      name ? "",
+      # Name of the file when pname + version is unspecified.
+      # Default to the basename of `url' (or of the first element of `urls').
+      name ? null,
 
       # for versioned downloads optionally take pname + version.
-      pname ? "",
-      version ? "",
+      pname ? null,
+      version ? null,
 
       # SRI hash.
       hash ? "",
@@ -234,21 +228,17 @@ lib.extendMkDerivation {
           "${lib.head mirrorList}${lib.elemAt mirrorSplit 1}";
     in
 
-    (
-      if (pname != "" && version != "") then
-        { inherit pname version; }
-      else
-        {
-          name =
-            if showURLs then
-              "urls"
-            else if name != "" then
-              name
-            else
-              baseNameOf (toString (builtins.head urls_));
-        }
-    )
-    // {
+    {
+      name =
+        if pname != null && version != null then
+          "${finalAttrs.pname}-${finalAttrs.version}"
+        else if showURLs then
+          "urls"
+        else if name != null then
+          name
+        else
+          baseNameOf (toString (lib.head urls_));
+
       builder = ./builder.sh;
 
       nativeBuildInputs = [ curl ] ++ nativeBuildInputs;
