From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ramalama: gate mlx runtime dependency
Date: Tue, 23 Jun 2026 07:47:44 +0000
Message-ID: <534507.patch.30ae7950eff4@nixpkgs.nixlore.dev>
In-Reply-To: <534507@nixpkgs.nixlore.dev>
References: <534507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534507/commits/30ae7950eff4c914e2563718a947a5a3dce8bbc9
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While mlx-lm package exists on Linux, ramalama explicitly limits this
backend to darwin only:

https://github.com/containers/ramalama/blob/e7b80033af2ca41572a835a5e598f59075246f46/ramalama/plugins/runtimes/inference/mlx.py#L88

Assisted-by: Codex gpt-5.6-sol xhigh
---
 pkgs/by-name/ra/ramalama/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index 9a3c24fca2dc..8225cb90d72a 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -54,11 +54,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     let
       binPackages = [
         llama-cpp-vulkan
+        python3Packages.huggingface-hub
       ]
-      ++ (with python3Packages; [
-        huggingface-hub
-        mlx-lm
-      ])
+      ++ lib.optional stdenv.hostPlatform.isDarwin python3Packages.mlx-lm
       ++ lib.optional withPodman podman;
     in
     ''
