From: "Ilan Joselevich" <personal@ilanjoselevich.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.torch: remove cuda_nvcc reference from lib output
Date: Wed, 14 Oct 2026 12:35:05 +0000
Message-ID: <573995.patch.e29dcd0d6d28@nixpkgs.nixlore.dev>
In-Reply-To: <573995@nixpkgs.nixlore.dev>
References: <573995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573995/commits/e29dcd0d6d28d23000cf37e1a631715c269f1b55
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops cuda_nvcc and its host toolchain (~1GB) from the closure of the lib output.

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/development/python-modules/torch/source/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index a1a3ddfbbb0f..960814c1ac0c 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -746,6 +746,10 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     mkdir -p "$cxxdev/nix-support"
     printWords "''${propagatedCxxBuildInputs[@]}" >> "$cxxdev/nix-support/propagated-build-inputs"
   ''
+  # nvcc leaves its library path in the device code, see cudaPackages.nccl.
+  + lib.optionalString cudaSupport ''
+    find "$lib/lib" -type f -exec remove-references-to -t ${lib.getBin cudaPackages.cuda_nvcc} '{}' +
+  ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     for f in $(ls $lib/lib/*.dylib); do
         install_name_tool -id $lib/lib/$(basename $f) $f || true
