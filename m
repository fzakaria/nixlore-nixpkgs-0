From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.asetmap: set license
Date: Mon, 04 May 2026 14:14:13 +0000
Message-ID: <516524.patch.96a7899c8ae0@nixpkgs.nixlore.dev>
In-Reply-To: <516524@nixpkgs.nixlore.dev>
References: <516524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516524/commits/96a7899c8ae0e01a64158488b1f1837b2181b5ea
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/dbuenzli/asetmap/blob/master/LICENSE.md
---
 pkgs/development/ocaml-modules/asetmap/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/asetmap/default.nix b/pkgs/development/ocaml-modules/asetmap/default.nix
index 0c1037e1c5ff..840cf7a5ae3a 100644
--- a/pkgs/development/ocaml-modules/asetmap/default.nix
+++ b/pkgs/development/ocaml-modules/asetmap/default.nix
@@ -1,4 +1,5 @@
 {
+  lib,
   fetchurl,
   buildDunePackage,
   topkg,
@@ -27,5 +28,8 @@ buildDunePackage (finalAttrs: {
 
   inherit (topkg) buildPhase installPhase;
 
-  meta = { inherit (ocaml.meta) platforms; };
+  meta = {
+    inherit (ocaml.meta) platforms;
+    license = lib.licenses.isc;
+  };
 })
