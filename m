From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nccl4py: 0.3.0 -> 0.3.1
Date: Sun, 09 Aug 2026 17:38:43 +0000
Message-ID: <550855.patch.9d8c16c73c21@nixpkgs.nixlore.dev>
In-Reply-To: <550855@nixpkgs.nixlore.dev>
References: <550855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550855/commits/9d8c16c73c21dc0314d325368b45c36a8af280ac
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nccl4py/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nccl4py/default.nix b/pkgs/development/python-modules/nccl4py/default.nix
index 724840ca641b..d0ae3b556d8f 100644
--- a/pkgs/development/python-modules/nccl4py/default.nix
+++ b/pkgs/development/python-modules/nccl4py/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
   cudaPackages,
   addDriverRunpath,
 
@@ -25,11 +26,16 @@ buildPythonPackage (finalAttrs: {
   # `nccl4py` is versioned independently of `nccl` and should be the
   # same as the contents of
   # `${cudaPackages.nccl.src}/bindings/nccl4py/nccl/_version.py`
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
   __structuredAttrs = true;
 
-  inherit (cudaPackages.nccl) src;
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nccl";
+    tag = "nccl4py-v${finalAttrs.version}";
+    hash = "sha256-jpgCUnUWWl2oihtHibgoQRnnXsQC6vlIjVX73i3bVqw=";
+  };
   sourceRoot = "${finalAttrs.src.name}/bindings/nccl4py";
 
   postPatch =
