From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.warp-lang: inherit cuda support
Date: Wed, 03 Dec 2025 10:11:49 +0000
Message-ID: <467427.patch.1dd5ccdf2c50@nixpkgs.nixlore.dev>
In-Reply-To: <467427@nixpkgs.nixlore.dev>
References: <467427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467427/commits/1dd5ccdf2c501c8384c1036ec23e6f1398c68a33
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warp-lang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index e4daa99ba064..cc004c796842 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -228,8 +228,8 @@ buildPythonPackage {
         # Use the references from args
         python' = python.withPackages (_: [
           warp-lang
-          jax
-          torch
+          (jax.override { inherit cudaSupport; })
+          (torch.override { inherit cudaSupport; })
         ]);
         # Disable paddlepaddle interop tests: malloc(): unaligned tcache chunk detected
         #  (paddlepaddle.override { inherit cudaSupport; })
