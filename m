From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx-lm: mark x86_64-darwin as bad platform
Date: Thu, 22 Jan 2026 00:03:00 +0000
Message-ID: <482479.patch.ee813d4b5aa4@nixpkgs.nixlore.dev>
In-Reply-To: <482479@nixpkgs.nixlore.dev>
References: <482479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482479/commits/ee813d4b5aa4b7ab8df79002a41548e509921092
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows consumers like ramalama use availableOn on the package to
conditionally require it on platforms that support mlx.
---
 pkgs/development/python-modules/mlx-lm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index 1143ebebd08f..91ffec0c3650 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -82,5 +82,9 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/ml-explore/mlx-lm";
     changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
+    badPlatforms = [
+      # Building for x86_64 on macOS is not supported by mlx (dependency)
+      "x86_64-darwin"
+    ];
   };
 })
