From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] xla: guard CUDA-related `meta.problems` behind `cudaSupport`
Date: Fri, 07 Aug 2026 02:45:44 +0000
Message-ID: <550073.patch.bae449b2c7fa@nixpkgs.nixlore.dev>
In-Reply-To: <550073@nixpkgs.nixlore.dev>
References: <550073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550073/commits/bae449b2c7faa6d9cf0d921013bbb3dd96fb0598
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xla/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xl/xla/package.nix b/pkgs/by-name/xl/xla/package.nix
index 26d9c68208fe..be6613dc87a7 100644
--- a/pkgs/by-name/xl/xla/package.nix
+++ b/pkgs/by-name/xl/xla/package.nix
@@ -596,7 +596,7 @@ in
     ++ lib.optionals cudaSupport ([ lib.licenses.nvidiaCudaRedist ] ++ cudaPackages.cudnn.meta.license);
     maintainers = with lib.maintainers; [ samuela ];
     platforms = [ "x86_64-linux" ];
-    problems = lib.optionalAttrs (!(lib.hasAttr cudaManifestHash cudaHashes)) {
+    problems = lib.optionalAttrs (cudaSupport && !(lib.hasAttr cudaManifestHash cudaHashes)) {
       unsupported-cuda-toolkit = {
         message = ''
           Unsupported cuda version for XLA.
