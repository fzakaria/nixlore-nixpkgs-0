From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] verible: fix build in darwin sandbox on Bazel 9
Date: Wed, 09 Dec 2026 20:15:51 +0000
Message-ID: <600006.patch.107c614c80ec@nixpkgs.nixlore.dev>
In-Reply-To: <600006@nixpkgs.nixlore.dev>
References: <600006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600006/commits/107c614c80ecb99f7a50d01d9c80ebd0baa9f61c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60b69310b9c19ce856e8a36913b337d24463c36c)
---
 pkgs/by-name/ve/verible/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/verible/package.nix b/pkgs/by-name/ve/verible/package.nix
index 49eea1bc9c70..497fb3dc535f 100644
--- a/pkgs/by-name/ve/verible/package.nix
+++ b/pkgs/by-name/ve/verible/package.nix
@@ -85,7 +85,7 @@ buildBazelPackage {
   '';
 
   preBuild = ''
-    patchShebangs $bazelOut/external/rules_cc*/cc/private/toolchain/generate_system_module_map.sh
+    patchShebangs $bazelUserRoot/vendor_dir/rules_cc*/cc/private/toolchain/generate_system_module_map.sh
   '';
 
   bazelTargets = [ ":install-binaries" ];
