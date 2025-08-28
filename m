From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/99] _cuda.lib.allowUnfreeCudaPredicate: handle license not having shortName
Date: Thu, 28 Aug 2025 00:23:32 +0000
Message-ID: <437723.patch.d2367f07180c@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723/commits/d2367f07180c54834b749a48e6dc797c8e0735c3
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
