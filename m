From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsCross.ghcjs.haskellPackages.reflex-dom: re-enable jobs
Date: Sun, 05 Oct 2025 10:18:06 +0000
Message-ID: <448803.patch.8d25a34ba4f2@nixpkgs.nixlore.dev>
In-Reply-To: <448803@nixpkgs.nixlore.dev>
References: <448803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448803/commits/8d25a34ba4f26ea81ffc3874b5b1854535ce5ea9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is possible since the platform configuration is applied after
configuration-common.nix (which contains the dontDistributes).
---
 .../haskell-modules/configuration-ghcjs-9.x.nix     | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
index 10a399e73063..3d2268de643f 100644
--- a/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghcjs-9.x.nix
@@ -35,9 +35,16 @@ with haskellLib;
   patch = haskellLib.disableParallelBuilding super.patch;
   reflex-dom-core = haskellLib.disableParallelBuilding super.reflex-dom-core;
 
-  reflex-dom = super.reflex-dom.override (drv: {
-    jsaddle-webkit2gtk = null;
-  });
+  # Marked as dontDistribute in -common because of jsaddle-webkit2gtk
+  # which requires an unmaintained version of libsoup. Since this dep
+  # is unnecessary for the JS backend, we can re-enable these jobs here.
+  reflex-dom = doDistribute (
+    super.reflex-dom.override (drv: {
+      jsaddle-webkit2gtk = null;
+    })
+  );
+  reflex-localize-dom = doDistribute super.reflex-localize-dom;
+  trasa-reflex = doDistribute super.trasa-reflex;
 
   miso-examples = pkgs.lib.pipe super.miso-examples [
     (addBuildDepends (
