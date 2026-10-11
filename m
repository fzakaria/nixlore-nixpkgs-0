From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages.rocm-docs-core: 1.34.0 -> 1.41.0
Date: Sun, 11 Oct 2026 10:40:37 +0000
Message-ID: <572767.patch.daf7b929c1e4@nixpkgs.nixlore.dev>
In-Reply-To: <572767@nixpkgs.nixlore.dev>
References: <572767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572767/commits/daf7b929c1e403789800fe4a6facee7a14a48407
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/rocm-docs-core/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/rocm-modules/rocm-docs-core/default.nix b/pkgs/development/rocm-modules/rocm-docs-core/default.nix
index 851883723247..6b4d3b59be04 100644
--- a/pkgs/development/rocm-modules/rocm-docs-core/default.nix
+++ b/pkgs/development/rocm-modules/rocm-docs-core/default.nix
@@ -24,14 +24,14 @@
 # FIXME: Move to rocmPackages_common
 buildPythonPackage (finalAttrs: {
   pname = "rocm-docs-core";
-  version = "1.34.0";
+  version = "1.41.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ROCm";
     repo = "rocm-docs-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dVX+e0nk9/GT0idXNvLwCuN8Fh/r0dWIvqToU9cxKxs=";
+    hash = "sha256-c4f4NFtRzbPoEOLnP7iiuVvcMBBWcKkS8EKDldKllDo=";
   };
 
   buildInputs = [ setuptools ];
@@ -55,6 +55,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonImportsCheck = [ "rocm_docs" ];
+  pythonRelaxDeps = [ "sphinx-book-theme" ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
