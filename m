From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] d-seams: 2.10.0 -> 2.11.0
Date: Fri, 16 Oct 2026 04:56:35 +0000
Message-ID: <574701.patch.17324120efb5@nixpkgs.nixlore.dev>
In-Reply-To: <574701@nixpkgs.nixlore.dev>
References: <574701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574701/commits/17324120efb5ee14f3b1cbde6210838fad25d53b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2.11.0 adds the linkcell and minimage Meson subprojects. minimage
gives the minimum image in tilted cells, without it the triclinic
distance tests fail, so use the new minimage package. linkcell is
only a faster neighbour search; keep it disabled for now.

Changelog: https://github.com/d-SEAMS/seams-core/releases/tag/v2.11.0

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/d-/d-seams/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/d-/d-seams/package.nix b/pkgs/by-name/d-/d-seams/package.nix
index 7144673c5862..1ff233e5c662 100644
--- a/pkgs/by-name/d-/d-seams/package.nix
+++ b/pkgs/by-name/d-/d-seams/package.nix
@@ -9,17 +9,18 @@
   blas,
   lapack,
   catch2_3,
+  minimage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "d-seams";
-  version = "2.10.0";
+  version = "2.11.0";
 
   src = fetchFromGitHub {
     owner = "d-SEAMS";
     repo = "seams-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gtDD0Nc3pC+7eLtH8h+c7j1E9OSGwUWip+Nu0LTOEmw=";
+    hash = "sha256-9tLjz+HrdJN0Ok1ByH/URGDnfFMCxtDec0bsQpb1EC4=";
   };
 
   doCheck = true;
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     blas
     lapack
     catch2_3
+    minimage
   ];
 
   mesonFlags = [
@@ -44,6 +46,8 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwith_ira=disabled"
     "-Dwith_sphericart=disabled"
     "-Dwith_nauty=disabled"
+    "-Dwith_linkcell=disabled"
+    "-Dwith_minimage=enabled"
   ];
 
   meta = {
