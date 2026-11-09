From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] cudaPackages.libcurand: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:33 +0000
Message-ID: <585270.patch.bcc326890f56@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/bcc326890f56ba4320367ea44029bc1c0eea5be0
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcurand.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcurand.nix b/pkgs/development/cuda-modules/packages/libcurand.nix
index 52c6fcb7d27d..1949173b8c96 100644
--- a/pkgs/development/cuda-modules/packages/libcurand.nix
+++ b/pkgs/development/cuda-modules/packages/libcurand.nix
@@ -27,5 +27,8 @@ buildRedist {
       pseudorandom and quasirandom numbers.
     '';
     homepage = "https://developer.nvidia.com/curand";
+    pkgConfigModules = [
+      "curand"
+    ];
   };
 }
