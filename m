From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kikit: 1.8.0 -> 1.8.1
Date: Sun, 07 Jun 2026 08:08:07 +0000
Message-ID: <529058.patch.4efbf94490c1@nixpkgs.nixlore.dev>
In-Reply-To: <529058@nixpkgs.nixlore.dev>
References: <529058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529058/commits/4efbf94490c1f9f31aa042cee985a5eb561cabc1
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/yaqwsx/KiKit/releases/tag/v1.8.1
Diff: https://github.com/yaqwsx/KiKit/compare/v1.8.0...v1.8.1
---
 pkgs/by-name/ki/kikit/default.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ki/kikit/default.nix b/pkgs/by-name/ki/kikit/default.nix
index 6c6bb4709dac..91e020fb0df0 100644
--- a/pkgs/by-name/ki/kikit/default.nix
+++ b/pkgs/by-name/ki/kikit/default.nix
@@ -4,7 +4,6 @@
   lib,
   bats,
   fetchFromGitHub,
-  fetchpatch2,
   buildPythonApplication,
   callPackage,
   kicad,
@@ -28,14 +27,14 @@ let
 in
 buildPythonApplication (finalAttrs: {
   pname = "kikit";
-  version = "1.8.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yaqwsx";
     repo = "KiKit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QhtdQgMgHaB0xj2hQ4MCptr5DDgCOfRClUSyYzrFQis=";
+    hash = "sha256-kwZ+lhC0rdmz6kCdjHvnz+lhYtN9y7xNtmHPMhOwwVI=";
     # Upstream uses versioneer, which relies on gitattributes substitution.
     # This leads to non-reproducible archives on GitHub.
     # See
@@ -47,20 +46,6 @@ buildPythonApplication (finalAttrs: {
     '';
   };
 
-  patches = [
-    # Remove when new release is tagged
-    # NOTE: not bumping the above with a `rev = latest git commit`
-    # because versioneer doesn't handle non-semver versions
-    # packaging.version.InvalidVersion: Invalid version: '1.8.0-unstable-2026-07-23'
-    # https://github.com/yaqwsx/KiKit/issues/925
-    # NOTE: .patch doesn't apply so using diff
-    (fetchpatch2 {
-      name = "fix-zone-duplication-on-kicad-10.0.5-and-numpy2-stencil-arc.diff";
-      url = "https://github.com/yaqwsx/KiKit/compare/6eb4e7aed72165c0179af485a1a1de2d98abfe95..054ac1a5be281e8d74052d3195ad5fb0a701a2ec.diff";
-      hash = "sha256-uN6FjhqCLgfZnyGLGg7j1FxHo/nUWYQ6rYVx7kUXh7g=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
