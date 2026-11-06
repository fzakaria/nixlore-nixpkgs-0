From: "Julien Moutinho" <julm@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xla: guard CUDA-related `meta.problems` behind `cudaSupport`
Date: Fri, 06 Nov 2026 00:33:34 +0000
Message-ID: <583831.patch.87904c946410@nixpkgs.nixlore.dev>
In-Reply-To: <583831@nixpkgs.nixlore.dev>
References: <583831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583831/commits/87904c9464107ce6063d0930507b14c632578761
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
