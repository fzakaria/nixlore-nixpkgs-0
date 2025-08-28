From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 96/99] cudaPackages.nsight_compute: patch shebangs in scripts
Date: Thu, 28 Aug 2025 00:24:56 +0000
Message-ID: <437723.patch.b90b6cd4ee13@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/b90b6cd4ee1300b14f18b3bf2e4bd7e882746507
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/packages/nsight_compute.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/nsight_compute.nix b/pkgs/development/cuda-modules/packages/nsight_compute.nix
index 0387e1c30e06..a172866713be 100644
--- a/pkgs/development/cuda-modules/packages/nsight_compute.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_compute.nix
@@ -58,6 +58,8 @@ buildRedist {
     fi
 
     rm -rf host/${archDir}/Mesa/
+
+    patchShebangs .
   '';
 
   postInstall = ''
