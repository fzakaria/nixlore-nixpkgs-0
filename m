From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] onnxruntime: remove obsolete darwinMinVersionHook
Date: Sat, 15 Nov 2025 19:34:24 +0000
Message-ID: <462019.patch.bbddbf367255@nixpkgs.nixlore.dev>
In-Reply-To: <462019@nixpkgs.nixlore.dev>
References: <462019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462019/commits/bbddbf36725515399d37a57789d63a0139d13abc
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onnxruntime/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index a15dc8cf0d95..fb6cec51b66f 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -22,7 +22,6 @@
   zlib,
   protobuf,
   microsoft-gsl,
-  darwinMinVersionHook,
   pythonSupport ? true,
   cudaSupport ? config.cudaSupport,
   ncclSupport ? cudaSupport && cudaPackages.nccl.meta.available,
@@ -186,9 +185,6 @@ effectiveStdenv.mkDerivation rec {
     rocmPackages.rccl
     rocmPackages.rocm-smi
     rocmPackages.roctracer
-  ]
-  ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [
-    (darwinMinVersionHook "13.3")
   ];
 
   nativeCheckInputs = [
