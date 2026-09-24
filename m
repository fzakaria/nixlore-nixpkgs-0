From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nccl4py: 0.5.0 -> 0.6.0
Date: Thu, 24 Sep 2026 08:29:38 +0000
Message-ID: <566419.patch.cd6d78303270@nixpkgs.nixlore.dev>
In-Reply-To: <566419@nixpkgs.nixlore.dev>
References: <566419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566419/commits/cd6d783032707aebf6ad3516575099c4d68ad00c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/nccl/compare/nccl4py-v0.5.0...nccl4py-v0.6.0

Changelog: https://github.com/NVIDIA/nccl/releases/tag/nccl4py-v0.6.0
---
 .../python-modules/nccl4py/default.nix           | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 2c0c8ed17a83..d45b60eecc6e 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -22,9 +22,9 @@
 
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "nccl4py";
-  # `nccl4py` is versioned independently of `nccl` and should be the same as the contents of
-  # `${cudaPackages.nccl.src}/bindings/nccl4py/nccl/core/_version.py`
-  version = "0.5.0";
+  # `nccl4py` is versioned independently of `nccl` and should be the same as the `nccl4py-v*` tag
+  # the sources are fetched from.
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,11 +32,19 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     owner = "NVIDIA";
     repo = "nccl";
     tag = "nccl4py-v${finalAttrs.version}";
-    hash = "sha256-f9hOqRJSC/tuRUAN6qKRaItHR62dG7mu1rtw9nJQhic=";
+    hash = "sha256-CzKSEhz/etQsEQ0m1IDJQC4Sp7vQjbk+Z/tJpcRqNZI=";
   };
   sourceRoot = "${finalAttrs.src.name}/bindings/nccl4py";
 
   postPatch = ''
+    # Upstream infers the version from the git metadata of the `nccl` repository, which is not
+    # available when building from the source tarball.
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'dynamic = ["version"]' \
+        'version = "${finalAttrs.version}"' \
+      --replace-fail '"setuptools-scm>=10.2,<11",' ""
+
     substituteInPlace nccl/bindings/_internal/nccl_linux.pyx \
       --replace-fail \
         'from cuda.pathfinder import load_nvidia_dynamic_lib' \
