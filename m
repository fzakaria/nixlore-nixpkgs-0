From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ramalama: remove explicit check of mlx-lm availability
Date: Sun, 25 Jan 2026 20:25:27 +0000
Message-ID: <483750.patch.04594bc62c63@nixpkgs.nixlore.dev>
In-Reply-To: <483750@nixpkgs.nixlore.dev>
References: <483750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483750/commits/04594bc62c633df93cd342e9d3baf0b1bc3c3a68
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's now available on linux and darwin for both cpu architectures
ramalama package targets.
---
 pkgs/by-name/ra/ramalama/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ra/ramalama/package.nix b/pkgs/by-name/ra/ramalama/package.nix
index 7408bbcce385..2c8199247888 100644
--- a/pkgs/by-name/ra/ramalama/package.nix
+++ b/pkgs/by-name/ra/ramalama/package.nix
@@ -56,13 +56,10 @@ python3Packages.buildPythonApplication rec {
             llama-cpp-vulkan
             podman
           ]
-          ++ (
-            with python3Packages;
-            [
-              huggingface-hub
-            ]
-            ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform mlx-lm) mlx-lm
-          )
+          ++ (with python3Packages; [
+            huggingface-hub
+            mlx-lm
+          ])
         )
       }
   '';
