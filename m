From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix cuda build
Date: Fri, 27 Nov 2026 16:17:39 +0000
Message-ID: <594247.patch.5f51998ffc28@nixpkgs.nixlore.dev>
In-Reply-To: <594247@nixpkgs.nixlore.dev>
References: <594247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594247/commits/5f51998ffc2899bf666c538fa02c5726c9f4aac2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ol/ollama/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index d65d0d478a5f..29b81997a140 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -82,6 +82,7 @@ let
     cudaPackages.cuda_cudart
     cudaPackages.libcublas
     cudaPackages.cccl
+    cudaPackages.cuda_nvml_dev # nvml.h
   ];
 
   vulkanLibs = [
