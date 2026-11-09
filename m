From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] cudaPackages.libcufile: use pkgConfigCheckHook
Date: Mon, 09 Nov 2026 05:53:31 +0000
Message-ID: <585270.patch.3164dddc87c0@nixpkgs.nixlore.dev>
In-Reply-To: <585270@nixpkgs.nixlore.dev>
References: <585270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585270/commits/3164dddc87c0384e1317d665061af2e192f99f83
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/cuda-modules/packages/libcufile.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/cuda-modules/packages/libcufile.nix b/pkgs/development/cuda-modules/packages/libcufile.nix
index a4959b1e629f..ca6caa9b85c8 100644
--- a/pkgs/development/cuda-modules/packages/libcufile.nix
+++ b/pkgs/development/cuda-modules/packages/libcufile.nix
@@ -46,5 +46,8 @@ buildRedist {
   meta = {
     description = "Library to leverage GDS technology";
     homepage = "https://docs.nvidia.com/gpudirect-storage/api-reference-guide";
+    pkgConfigModules = [
+      "cufile"
+    ];
   };
 }
