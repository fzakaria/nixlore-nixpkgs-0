From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] xla: only flag unsupported CUDA toolkit when cudaSupport is enabled
Date: Fri, 31 Oct 2025 18:53:34 +0000
Message-ID: <457326.patch.a05fcbf7b688@nixpkgs.nixlore.dev>
In-Reply-To: <457326@nixpkgs.nixlore.dev>
References: <457326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457326/commits/a05fcbf7b688e114616a6caab4c21bbc6ac9c4d6
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The unsupported-cuda-toolkit problem was attached regardless of
cudaSupport, so any change to the default cudaPackages manifests marked
the CPU-only package (the default) as broken too.

Assisted-by: Claude Code (claude-opus-5-5)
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
