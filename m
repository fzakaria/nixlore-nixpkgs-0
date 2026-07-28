From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kikit: fix for zone duplication
Date: Tue, 28 Jul 2026 13:21:52 +0000
Message-ID: <546688.patch.e1e1db3f609c@nixpkgs.nixlore.dev>
In-Reply-To: <546688@nixpkgs.nixlore.dev>
References: <546688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546688/commits/e1e1db3f609c46dec494fa8878812eca579a058b
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/ki/kikit/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index d17ac3f944d2..6c6bb4709dac 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -4,8 +4,7 @@
   lib,
   bats,
   fetchFromGitHub,
-  fetchpatch,
-  python,
+  fetchpatch2,
   buildPythonApplication,
   callPackage,
   kicad,
@@ -49,10 +48,16 @@ buildPythonApplication (finalAttrs: {
   };
 
   patches = [
-    (fetchpatch {
-      name = "fix-stencil-arc-numpy2.patch";
-      url = "https://github.com/yaqwsx/KiKit/commit/036ca08fc380dd2c5b8b3ba2adc4215f4114e975.patch?full_index=1";
-      hash = "sha256-AmvH822nAubqVhl1PEKvE0Ij/K0NrBsSvnMUJXgxmfI=";
+    # Remove when new release is tagged
+    # NOTE: not bumping the above with a `rev = latest git commit`
+    # because versioneer doesn't handle non-semver versions
+    # packaging.version.InvalidVersion: Invalid version: '1.8.0-unstable-2026-07-23'
+    # https://github.com/yaqwsx/KiKit/issues/925
+    # NOTE: .patch doesn't apply so using diff
+    (fetchpatch2 {
+      name = "fix-zone-duplication-on-kicad-10.0.5-and-numpy2-stencil-arc.diff";
+      url = "https://github.com/yaqwsx/KiKit/compare/6eb4e7aed72165c0179af485a1a1de2d98abfe95..054ac1a5be281e8d74052d3195ad5fb0a701a2ec.diff";
+      hash = "sha256-uN6FjhqCLgfZnyGLGg7j1FxHo/nUWYQ6rYVx7kUXh7g=";
     })
   ];
 
