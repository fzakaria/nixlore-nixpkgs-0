From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/wyoming/piper: fix cudaSupport reference
Date: Sat, 20 Sep 2025 14:50:50 +0000
Message-ID: <444661.patch.1753e8b61ae3@nixpkgs.nixlore.dev>
In-Reply-To: <444661@nixpkgs.nixlore.dev>
References: <444661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444661/commits/1753e8b61ae3eb33f7a2402202d0fcce115d9da6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to reference the config attribute set from the package set.

Fixes: #444597
---
 nixos/modules/services/home-automation/wyoming/piper.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 250d46c76bbd..c43f7ab1e00f 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -103,8 +103,8 @@ in
 
               useCUDA = mkOption {
                 type = bool;
-                default = config.cudaSupport;
-                defaultText = literalExpression "config.cudaSupport";
+                default = pkgs.config.cudaSupport;
+                defaultText = literalExpression "pkgs.config.cudaSupport";
                 description = ''
                   Whether to accelerate the underlying onnxruntime library with CUDA.
                 '';
