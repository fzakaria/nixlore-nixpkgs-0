From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/splice: bring mapAttrs into scope
Date: Mon, 06 Apr 2026 10:31:11 +0000
Message-ID: <507232.patch.d7dff39146a2@nixpkgs.nixlore.dev>
In-Reply-To: <507232@nixpkgs.nixlore.dev>
References: <507232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507232/commits/d7dff39146a2bfa4f9ecc2e9c2c88a83894910de
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

... and take it from lib. Inconsequential, but it's a good convention
because it has occasional improvements to builtins' intentionally
highly unchanging behavior.
---
 pkgs/top-level/splice.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 5468d23c377d..c08aceaa2abf 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -18,6 +18,7 @@ lib: pkgs: actuallySplice:
 
 let
   inherit (lib.customisation) mapCrossIndex renameCrossIndexFrom;
+  inherit (lib) mapAttrs;
 
   spliceReal =
     inputs:
@@ -66,7 +67,7 @@ let
           # `__functor__` for functions instead.
           defaultValue;
     in
-    builtins.mapAttrs merge mash;
+    mapAttrs merge mash;
 
   splicePackages =
     {
