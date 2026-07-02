From: "David Wronek" <david.wronek@mainlining.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mitm-cache: fetch: drop query
Date: Thu, 02 Jul 2026 14:56:52 +0000
Message-ID: <537833.patch.31edeb652d0d@nixpkgs.nixlore.dev>
In-Reply-To: <537833@nixpkgs.nixlore.dev>
References: <537833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537833/commits/31edeb652d0dad962f1f3cccde2bff4b058d7aee
X-GitHub-Login: ungeskriptet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mitm-cache ignores the query:
https://github.com/chayleaf/mitm-cache/blob/382b822/src/main.rs#L90

This fixes fetching URLs with query parameters.

Signed-off-by: David Wronek <david.wronek@mainlining.org>
---
 pkgs/by-name/mi/mitm-cache/fetch.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/mitm-cache/fetch.nix b/pkgs/by-name/mi/mitm-cache/fetch.nix
index 6917bbeb8ce2..37a73887d99e 100644
--- a/pkgs/by-name/mi/mitm-cache/fetch.nix
+++ b/pkgs/by-name/mi/mitm-cache/fetch.nix
@@ -19,15 +19,18 @@ let
 
   urlToPath =
     url:
-    if lib.hasPrefix "https://" url then
-      (
-        let
-          url' = lib.drop 2 (lib.splitString "/" url);
-        in
-        "https/${builtins.concatStringsSep "/" url'}"
-      )
-    else
-      builtins.replaceStrings [ "://" ] [ "/" ] url;
+    lib.elemAt (lib.splitString "?" (
+      if lib.hasPrefix "https://" url then
+        (
+          let
+            url' = lib.drop 2 (lib.splitString "/" url);
+          in
+          "https/${builtins.concatStringsSep "/" url'}"
+        )
+      else
+        builtins.replaceStrings [ "://" ] [ "/" ] url
+    )) 0;
+
   code = ''
     mkdir -p "$out"
     cd "$out"
