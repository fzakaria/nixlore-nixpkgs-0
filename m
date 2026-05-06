From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.cnvkit: modernize
Date: Wed, 06 May 2026 21:12:07 +0000
Message-ID: <517438.patch.656ec9333157@nixpkgs.nixlore.dev>
In-Reply-To: <517438@nixpkgs.nixlore.dev>
References: <517438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517438/commits/656ec93331577598d4c7e637939955f87c49f07a
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cnvkit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/cnvkit/default.nix b/pkgs/development/python-modules/cnvkit/default.nix
index 7007cbcabd7d..8a2dffbc9fb4 100644
--- a/pkgs/development/python-modules/cnvkit/default.nix
+++ b/pkgs/development/python-modules/cnvkit/default.nix
@@ -23,7 +23,7 @@
   pytestCheckHook,
 
 }:
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "cnvkit";
   version = "0.9.13";
   pyproject = true;
@@ -31,7 +31,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "etal";
     repo = "cnvkit";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-6W0rJUeHO7m3zacgkL3WzyFVmdet1zJAGyafsQv1AXE=";
   };
 
@@ -133,8 +133,8 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://cnvkit.readthedocs.io";
     description = "Python library and command-line software toolkit to infer and visualize copy number from high-throughput DNA sequencing data";
-    changelog = "https://github.com/etal/cnvkit/releases/tag/v${version}";
+    changelog = "https://github.com/etal/cnvkit/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ lib.maintainers.jbedo ];
   };
-}
+})
