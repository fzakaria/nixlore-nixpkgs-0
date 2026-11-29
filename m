From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfabric: fix build with cuda 12
Date: Sun, 29 Nov 2026 05:50:14 +0000
Message-ID: <594899.patch.57decd394a40@nixpkgs.nixlore.dev>
In-Reply-To: <594899@nixpkgs.nixlore.dev>
References: <594899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594899/commits/57decd394a400b27bfae2c3a3bd439d561311405
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libfabric/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/li/libfabric/package.nix b/pkgs/by-name/li/libfabric/package.nix
index 6f469ef8de6a..27711ab4f69e 100644
--- a/pkgs/by-name/li/libfabric/package.nix
+++ b/pkgs/by-name/li/libfabric/package.nix
@@ -57,6 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
         cuda_cudart
         cuda_nvml_dev
       ]
+      ++ lib.optionals (cudaOlder "13.0") [ (lib.getInclude cuda_nvcc) ]
     );
 
   configureFlags = [
