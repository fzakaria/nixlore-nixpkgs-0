From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.customisation: remove unsafeGetAttrPos workaround
Date: Tue, 12 Aug 2025 13:54:23 +0000
Message-ID: <433101.patch.dd435697b314@nixpkgs.nixlore.dev>
In-Reply-To: <433101@nixpkgs.nixlore.dev>
References: <433101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433101/commits/dd435697b31467d6b0f4112ed519aafc140bb6de
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could have been done a while ago, minver has been > 2.3.4 for quite
some time already.
---
 lib/customisation.nix | 11 +----------
 1 file changed, 1 insertion(+), 10 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 7c24dc242d06..802c9ef9a4b8 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -285,18 +285,9 @@ rec {
         arg:
         let
           loc = builtins.unsafeGetAttrPos arg fargs;
-          # loc' can be removed once lib/minver.nix is >2.3.4, since that includes
-          # https://github.com/NixOS/nix/pull/3468 which makes loc be non-null
-          loc' =
-            if loc != null then
-              loc.file + ":" + toString loc.line
-            else if !isFunction fn then
-              toString (lib.filesystem.resolveDefaultNix fn)
-            else
-              "<unknown location>";
         in
         "Function called without required argument \"${arg}\" at "
-        + "${loc'}${prettySuggestions (getSuggestions arg)}";
+        + "${loc.file}:${loc.line}${prettySuggestions (getSuggestions arg)}";
 
       # Only show the error for the first missing argument
       error = errorForArg (head (attrNames missingArgs));
