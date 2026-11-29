From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stable-diffusion-cpp: Add web ui
Date: Sun, 29 Nov 2026 08:11:06 +0000
Message-ID: <594938.patch.92942b4c2a5d@nixpkgs.nixlore.dev>
In-Reply-To: <594938@nixpkgs.nixlore.dev>
References: <594938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594938/commits/92942b4c2a5d5437d08b8d872ea4f88147e7a5b1
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../st/stable-diffusion-cpp/package.nix       | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index 4973e95ea7f0..8ee75b5a24ba 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -7,6 +7,10 @@
   pkg-config,
   python3,
   autoAddDriverRunpath,
+  fetchPnpmDeps,
+  nodejs,
+  pnpm_10,
+  pnpmConfigHook,
 
   config ? { },
 
@@ -60,6 +64,9 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
     pkg-config
+    nodejs
+    pnpm_10
+    pnpmConfigHook
   ]
   ++ optionals cudaSupport [
     (cudaPackages.cuda_nvcc)
@@ -96,8 +103,20 @@ effectiveStdenv.mkDerivation (finalAttrs: {
       apple-sdk
     ]);
 
+  pnpmRoot = "../examples/server/frontend";
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) src;
+    pname = "stable-diffusion-cpp-webui";
+    version = finalAttrs.version;
+    sourceRoot = "${finalAttrs.src.name}/examples/server/frontend";
+    pnpm = pnpm_10;
+    fetcherVersion = 3;
+    hash = "sha256-g+KYypXv8sg3PXI3WI8FhY5bOxd4tb7gD35vWRbmXNc=";
+  };
+
   cmakeFlags = [
     (cmakeBool "SD_BUILD_EXAMPLES" true)
+    (cmakeBool "SD_SERVER_BUILD_FRONTEND" true)
     (cmakeBool "SD_BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
     (cmakeBool "SD_USE_SYSTEM_GGML" false)
     (cmakeBool "SD_CUDA" cudaSupport)
