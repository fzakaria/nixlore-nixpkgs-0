From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildGoModule: reference allowGoReference from finalAttrs
Date: Wed, 10 Sep 2025 17:46:18 +0000
Message-ID: <441836.patch.1fa17f4fa34f@nixpkgs.nixlore.dev>
In-Reply-To: <441836@nixpkgs.nixlore.dev>
References: <441836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441836/commits/1fa17f4fa34ff00147ac23dd0679b456646987c1
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/go/module.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/go/module.nix b/pkgs/build-support/go/module.nix
index 00ba03533e34..b1e1a23eea71 100644
--- a/pkgs/build-support/go/module.nix
+++ b/pkgs/build-support/go/module.nix
@@ -250,7 +250,7 @@ lib.extendMkDerivation {
         ++
           lib.warnIf (builtins.elem "-trimpath" GOFLAGS)
             "`-trimpath` is added by default to GOFLAGS by buildGoModule when allowGoReference isn't set to true"
-            (lib.optional (!allowGoReference) "-trimpath");
+            (lib.optional (!finalAttrs.allowGoReference) "-trimpath");
 
       inherit enableParallelBuilding;
 
@@ -410,7 +410,8 @@ lib.extendMkDerivation {
 
       strictDeps = true;
 
-      disallowedReferences = lib.optional (!allowGoReference) go;
+      inherit allowGoReference;
+      disallowedReferences = lib.optional (!finalAttrs.allowGoReference) go;
 
       passthru = {
         inherit go;
