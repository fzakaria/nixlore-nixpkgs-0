From: "Alexander Bantyev" <balsoft@balsoft.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fetchurl: re-use lib.normalizeHashes
Date: Fri, 19 Sep 2025 12:27:47 +0000
Message-ID: <444328.patch.97a62ed9bdc7@nixpkgs.nixlore.dev>
In-Reply-To: <444328@nixpkgs.nixlore.dev>
References: <444328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444328/commits/97a62ed9bdc734d5a3e4ce12832ca9264dbd8c70
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re-uses normalizeHashes instead of reimplementing it in a verbose way.
---
 pkgs/build-support/fetchurl/default.nix | 66 +++++++------------------
 1 file changed, 18 insertions(+), 48 deletions(-)

diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
index 2bdacb2f341f..84ad1cfa28cd 100644
--- a/pkgs/build-support/fetchurl/default.nix
+++ b/pkgs/build-support/fetchurl/default.nix
@@ -144,54 +144,24 @@ let
     in
     if u == [ ] then throw "urls is empty after rewriteURL (was ${toString preRewriteUrls})" else u;
 
-  hash_ =
-    if
-      with lib.lists;
-      length (
-        filter (s: s != "") [
-          hash
-          outputHash
-          sha1
-          sha256
-          sha512
-        ]
-      ) > 1
-    then
-      throw "multiple hashes passed to fetchurl: ${lib.generators.toPretty { } urls_}"
-    else
-
-    if hash != "" then
-      {
-        outputHashAlgo = null;
-        outputHash = hash;
-      }
-    else if outputHash != "" then
-      if outputHashAlgo != "" then
-        { inherit outputHashAlgo outputHash; }
-      else
-        throw "fetchurl was passed outputHash without outputHashAlgo: ${lib.generators.toPretty { } urls_}"
-    else if sha512 != "" then
-      {
-        outputHashAlgo = "sha512";
-        outputHash = sha512;
-      }
-    else if sha256 != "" then
-      {
-        outputHashAlgo = "sha256";
-        outputHash = sha256;
-      }
-    else if sha1 != "" then
-      {
-        outputHashAlgo = "sha1";
-        outputHash = sha1;
-      }
-    else if cacert != null then
-      {
-        outputHashAlgo = "sha256";
-        outputHash = "";
-      }
-    else
-      throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty { } urls_}";
+  hashAttrsUnfiltered = {
+    inherit
+      hash
+      sha256
+      sha512
+      sha1
+      outputHash
+      outputHashAlgo
+      ;
+  };
+  hashAttrsFiltered = lib.filterAttrs (_: hash: hash != "") hashAttrsUnfiltered;
+  # Only allow fake hash (by setting `hash = ""`) if we have cacert (and thus can avoid MITM attacks)
+  hashAttrs =
+    if hashAttrsFiltered == { } && cacert != null then { hash = ""; } else hashAttrsFiltered;
+  hash_ = lib.fetchers.normalizeHash {
+    hashTypes = builtins.attrNames hashAttrsUnfiltered;
+    fetcher = "fetchurl (${lib.concatMapStringsSep ", " lib.escapeShellArg preRewriteUrls})";
+  } hashAttrs;
 
   resolvedUrl =
     let
