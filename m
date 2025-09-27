From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildGoModule: use lib.getFinalPassthruWith
Date: Sat, 27 Sep 2025 20:28:00 +0000
Message-ID: <446760.patch.bf283919bdb1@nixpkgs.nixlore.dev>
In-Reply-To: <446760@nixpkgs.nixlore.dev>
References: <446760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446760/commits/bf283919bdb130efe0f73e6b5818f638b9779403
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index c9ed1cf0e36e..cfb133fdf7de 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -69,6 +69,12 @@ lib.extendMkDerivation {
 
       ...
     }@args:
+    let
+      getFinalPassthruOr = lib.getFinalPassthruWith {
+        prefix = "buildGoModule: ${finalAttrs.name or finalAttrs.pname}: ";
+        handler = lib.warn;
+      } finalAttrs;
+    in
     {
       inherit
         modRoot
@@ -205,15 +211,7 @@ lib.extendMkDerivation {
             outputHashAlgo = if finalAttrs.vendorHash == "" then "sha256" else null;
             # in case an overlay clears passthru by accident, don't fail evaluation
           }).overrideAttrs
-            (
-              let
-                pos = builtins.unsafeGetAttrPos "passthru" finalAttrs;
-                posString =
-                  if pos == null then "unknown" else "${pos.file}:${toString pos.line}:${toString pos.column}";
-              in
-              finalAttrs.passthru.overrideModAttrs
-                or (lib.warn "buildGoModule: ${finalAttrs.name or finalAttrs.pname}: passthru.overrideModAttrs missing after overrideAttrs. Last overridden at ${posString}." overrideModAttrs)
-            );
+            (getFinalPassthruOr "overrideModAttrs" overrideModAttrs);
 
       nativeBuildInputs = [ go ] ++ nativeBuildInputs;
 
