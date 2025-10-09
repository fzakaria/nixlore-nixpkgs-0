From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/60] _cuda.lib.allowUnfreeCudaPredicate: handle license not having shortName
Date: Thu, 09 Oct 2025 22:40:48 +0000
Message-ID: <450477.patch.d151a6ea5f3e@nixpkgs.nixlore.dev>
In-Reply-To: <450477@nixpkgs.nixlore.dev>
References: <450477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450477/commits/d151a6ea5f3e43e77c0e7a926b17eb859f9bc149
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Connor Baker <ConnorBaker01@gmail.com>
---
 pkgs/development/cuda-modules/_cuda/lib/cuda.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
index abae22f9d4f8..09cf9c588f4a 100644
--- a/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
+++ b/pkgs/development/cuda-modules/_cuda/lib/cuda.nix
@@ -121,7 +121,7 @@
       ++ lib.map (license: license.shortName) (lib.attrValues _cuda.lib.licenses);
     in
     package:
-    lib.all (license: license.free || lib.elem license.shortName cudaLicenseNames) (
+    lib.all (license: license.free || lib.elem (license.shortName or null) cudaLicenseNames) (
       lib.toList package.meta.license
     );
 }
