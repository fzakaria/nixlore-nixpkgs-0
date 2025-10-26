From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] lib.customisation.callPackagesWith: support optional f.argSelectors
Date: Sun, 26 Oct 2025 11:52:49 +0000
Message-ID: <455805.patch.8daf2c7456fe@nixpkgs.nixlore.dev>
In-Reply-To: <455805@nixpkgs.nixlore.dev>
References: <455805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455805/commits/8daf2c7456fea4679f8945541656425274bff27a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 7277bba955ae..c7c1c8d3f79d 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -369,9 +369,25 @@ rec {
       f = if isFunction fn then fn else import fn;
       auto = intersectAttrs (functionArgs f) autoArgs;
       mirrorArgs = mirrorFunctionArgs f;
-      origArgs = auto // args;
+
+      argSelectors = f.argSelectors or { };
+      selectedArgs = mapAttrs (_: select: select autoArgs) argSelectors;
+
+      customArgs = selectedArgs // args;
+      origArgs = auto // customArgs;
       pkgs = f origArgs;
-      mkAttrOverridable = name: _: makeOverridable (mirrorArgs (newArgs: (f newArgs).${name})) origArgs;
+      mkAttrOverridable =
+        name: _:
+        let
+          result = makeOverridable (mirrorArgs (newArgs: (f newArgs).${name})) origArgs;
+        in
+        if isAttrs result then
+          result
+          // {
+            override = result.override // optionalAttrs (args == { }) { inherit argSelectors; };
+          }
+        else
+          result;
     in
     if isDerivation pkgs then
       throw (
