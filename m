From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.customisation.callPackageWith: fix line number interpolation
Date: Fri, 22 Aug 2025 17:49:49 +0000
Message-ID: <435941.patch.5a07f707c587@nixpkgs.nixlore.dev>
In-Reply-To: <435941@nixpkgs.nixlore.dev>
References: <435941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435941/commits/5a07f707c58763a1e72e0ea0c046e060589d9cef
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to use `toString` on `loc.line` because it is an int.
---
 lib/customisation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 802c9ef9a4b8..ba06dfb8055b 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -287,7 +287,7 @@ rec {
           loc = builtins.unsafeGetAttrPos arg fargs;
         in
         "Function called without required argument \"${arg}\" at "
-        + "${loc.file}:${loc.line}${prettySuggestions (getSuggestions arg)}";
+        + "${loc.file}:${toString loc.line}${prettySuggestions (getSuggestions arg)}";
 
       # Only show the error for the first missing argument
       error = errorForArg (head (attrNames missingArgs));
