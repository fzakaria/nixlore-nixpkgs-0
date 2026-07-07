From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.customisation.callPackageWith: warn on functors
Date: Tue, 07 Jul 2026 00:42:47 +0000
Message-ID: <539110.patch.c817c6fef361@nixpkgs.nixlore.dev>
In-Reply-To: <539110@nixpkgs.nixlore.dev>
References: <539110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539110/commits/c817c6fef36196f006e1de82746d13609b891663
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 9bb7e01d8f13..a6289ad03498 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -31,6 +31,7 @@ let
     deepSeq
     extends
     id
+    warn
     ;
   inherit (lib.strings) levenshtein levenshteinAtMost;
 
@@ -303,11 +304,27 @@ rec {
           loc' = if loc != null then loc.file + ":" + toString loc.line else "<unknown location>";
         in
         "lib.customisation.callPackageWith: Function called without required argument \"${arg}\" at ${loc'}${prettySuggestions (getSuggestions arg)}";
+      inherit (builtins) functionArgs;
+      functionArgsWithWarn =
+        f:
+        if f ? __functor then
+          let
+            pos = builtins.unsafeGetAttrPos "__functor" f;
+          in
+          warn ''
+            `lib.customisation.callPackageWith` was called with a functor in ${
+              if pos != null then "unknown position" else "${pos.file}:${toString pos.line}"
+            }.
+            This is deprecated as of Nixpkgs 26.11, and will be unsupported in a
+            future release.
+          '' (f.__functionArgs or (functionArgs (f.__functor f)))
+        else
+          functionArgs f;
     in
     autoArgs: fn: args:
     let
       f = if isFunction fn then fn else import fn;
-      fargs = functionArgs f;
+      fargs = functionArgsWithWarn f;
 
       # All arguments that will be passed to the function
       # This includes automatic ones and ones passed explicitly
