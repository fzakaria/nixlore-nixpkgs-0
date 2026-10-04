From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: set meta.problems when the current CUDA/cuDNN couple is not supported
Date: Sun, 04 Oct 2026 16:03:46 +0000
Message-ID: <570210.patch.1f095744e244@nixpkgs.nixlore.dev>
In-Reply-To: <570210@nixpkgs.nixlore.dev>
References: <570210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570210/commits/1f095744e2440402cd85114ee19adab09cbb2524
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xla/package.nix | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index 97dc920313f1..26d9c68208fe 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -44,6 +44,13 @@ let
   cudaManifests = { inherit (cudaPackages.manifests) cuda cudnn; };
   cudaManifestHash = builtins.hashString "sha256" (builtins.toJSON cudaManifests);
   cudaLocal = callPackage ./cuda-local.nix { inherit cudaPackages; };
+  cudaHashes = {
+    "41d8c351dd9ceb95086c8fc2ebcb49b317c5082393220e5919372a7860487c60" =
+      "sha256-BXPlzvYSCOudbKgHU/IhHaHG5umNBGgD0hKl7jnOxcc=";
+  };
+  cudaHash =
+    cudaHashes.${cudaManifestHash} or throw
+      "xla: no Bazel dependency hash for these CUDA/cuDNN manifests; overrideAttrs with deps.overrideAttrs { outputHash = ...; outputHashAlgo = \"sha256\"; } (see tests/README.md)";
 
   # Keep a real build-only driver, not a toolkit stub, for CUDA-linked exec
   # tools. CCCL has its own LOCAL_CCCL_PATH hook and stays pinned by XLA.
@@ -287,11 +294,7 @@ in
         cpu.x86_64-linux = "sha256-wbLvzCLpFw4+QF86zIBroAeFrwqUTe31aJV7tcjhSZE=";
         # This hash covers the selected manifests, not cudaCapabilities. Alternate
         # manifests need a caller-supplied deps outputHash/outputHashAlgo override.
-        cuda.x86_64-linux =
-          if cudaManifestHash == "41d8c351dd9ceb95086c8fc2ebcb49b317c5082393220e5919372a7860487c60" then
-            "sha256-BXPlzvYSCOudbKgHU/IhHaHG5umNBGgD0hKl7jnOxcc="
-          else
-            throw "xla: no Bazel dependency hash for these CUDA/cuDNN manifests; overrideAttrs with deps.overrideAttrs { outputHash = ...; outputHashAlgo = \"sha256\"; } (see tests/README.md)";
+        cuda.x86_64-linux = cudaHash;
       }
       .${if cudaSupport then "cuda" else "cpu"}.${stdenv.hostPlatform.system}
         or (throw "unsupported system: ${stdenv.hostPlatform.system}");
@@ -593,6 +596,16 @@ in
     ++ lib.optionals cudaSupport ([ lib.licenses.nvidiaCudaRedist ] ++ cudaPackages.cudnn.meta.license);
     maintainers = with lib.maintainers; [ samuela ];
     platforms = [ "x86_64-linux" ];
+    problems = lib.optionalAttrs (!(lib.hasAttr cudaManifestHash cudaHashes)) {
+      unsupported-cuda-toolkit = {
+        message = ''
+          Unsupported cuda version for XLA.
+            Current `cudaManifestHash`: ${cudaManifestHash}
+            Supported hash(es): ${lib.concatStringsSep ", " (builtins.attrNames cudaHashes)}
+        '';
+        kind = "broken";
+      };
+    };
   };
 }).overrideAttrs
   # buildBazelPackage accepts only an attrset, not mkDerivation's finalAttrs callback.
