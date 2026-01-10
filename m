From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paddlepaddle: mark as broken for unsupported cuda versions
Date: Sat, 10 Jan 2026 20:26:17 +0000
Message-ID: <478801.patch.037c3f13dbf2@nixpkgs.nixlore.dev>
In-Reply-To: <478801@nixpkgs.nixlore.dev>
References: <478801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478801/commits/037c3f13dbf205fdab9a37d2cb2301dfd2e008aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paddlepaddle/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index fe0f6519409f..f2b7360b2eb5 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -39,8 +39,9 @@ let
   throwSystem = throw "Unsupported system: ${stdenv.hostPlatform.system}";
   systemSources = sources."${stdenv.hostPlatform.system}" or throwSystem;
 
-  supportedCudaVersions = lib.concatStringsSep ", " (builtins.attrNames systemSources.gpu);
-  throwCuda = throw "Unsupported CUDA version: ${cudaVersion}. Supported versions: ${supportedCudaVersions}";
+  supportedCudaVersions = builtins.attrNames systemSources.gpu;
+  supportedCudaVersionsString = lib.concatStringsSep ", " supportedCudaVersions;
+  throwCuda = throw "Unsupported CUDA version: ${cudaVersion}. Supported versions: ${supportedCudaVersionsString}";
   platformSources =
     if cudaSupport then systemSources.gpu.${cudaVersion} or throwCuda else systemSources.cpu;
 
@@ -157,5 +158,6 @@ buildPythonPackage {
       "aarch64-darwin"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    broken = cudaSupport && (!(builtins.elem cudaVersion supportedCudaVersions));
   };
 }
