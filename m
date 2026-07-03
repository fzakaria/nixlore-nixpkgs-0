From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lib.warnOnInstantiate: cleanup overrideAttrs wrapping
Date: Fri, 03 Jul 2026 15:13:09 +0000
Message-ID: <538143.patch.45b1d86440bf@nixpkgs.nixlore.dev>
In-Reply-To: <538143@nixpkgs.nixlore.dev>
References: <538143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538143/commits/45b1d86440bfbace2fbbfce38a183106ebe3eff3
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/derivations.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/lib/derivations.nix b/lib/derivations.nix
index 490bf3ae6241..2996bcaf76e6 100644
--- a/lib/derivations.nix
+++ b/lib/derivations.nix
@@ -14,6 +14,7 @@ let
     ;
 
   inherit (lib.trivial)
+    isFunction
     warn
     ;
 
@@ -274,10 +275,8 @@ in
     drv
     // genAttrs paths (name: warn msg drv.${name})
     // genAttrs (drv.outputs or [ ]) (name: warnOnInstantiate msg drv.${name})
-    // (
-      if drv ? overrideAttrs && builtins.isFunction drv.overrideAttrs then
-        { overrideAttrs = x: lib.derivations.warnOnInstantiate msg (drv.overrideAttrs x); }
-      else
-        { }
-    );
+    // {
+      ${if isFunction (drv.overrideAttrs or null) then "overrideAttrs" else null} =
+        args: warnOnInstantiate msg (drv.overrideAttrs args);
+    };
 }
