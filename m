From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] python3Packages.xformers: pass custom stdenv to buildPythonApplication with an override
Date: Mon, 05 Jan 2026 20:40:38 +0000
Message-ID: <477273.patch.810e4f666d9b@nixpkgs.nixlore.dev>
In-Reply-To: <477273@nixpkgs.nixlore.dev>
References: <477273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477273/commits/810e4f666d9bb1611cf19b105b4692c7b4872395
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing `stdenv` directly to `buildPythonPackage` or `buildPythonApplication`
is deprecated with `oldestSupportedRelease = 2511`.

(cherry picked from commit ee013f1a6c1c40db86e6e3777411aca05747b0d3)
---
 pkgs/development/python-modules/xformers/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index a39f5154cf3d..8054520520d9 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -35,8 +35,9 @@ let
   # version 0.0.32.post2 was confirmed to break CUDA.
   # Remove this note once the latest published revision "just works".
   version = "0.0.30";
+  effectiveStdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
 in
-buildPythonPackage {
+buildPythonPackage.override { stdenv = effectiveStdenv; } {
   pname = "xformers";
   inherit version;
   pyproject = true;
@@ -66,8 +67,6 @@ buildPythonPackage {
     TORCH_CUDA_ARCH_LIST = "${lib.concatStringsSep ";" torch.cudaCapabilities}";
   };
 
-  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv;
-
   buildInputs =
     lib.optional stdenv.hostPlatform.isDarwin openmp
     ++ lib.optionals cudaSupport (
