From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] cudaPackage: don't splice makeScopeWithSplicing' output
Date: Wed, 22 Jul 2026 12:27:08 +0000
Message-ID: <544532.patch.58c44d6ddae8@nixpkgs.nixlore.dev>
In-Reply-To: <544532@nixpkgs.nixlore.dev>
References: <544532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544532/commits/58c44d6ddae848f94f28f8e2c1bb17d0a5d970a5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/cuda-modules/default.nix b/pkgs/development/cuda-modules/default.nix
index 734075a502f2..a0ddc56d151f 100644
--- a/pkgs/development/cuda-modules/default.nix
+++ b/pkgs/development/cuda-modules/default.nix
@@ -192,6 +192,7 @@ let
         # In pkgs', the default CUDA package set is always the one we've constructed here.
         otherSplices = pkgs'.generateSplicesForMkScope [ "cudaPackages" ];
         f = extends composedExtensions cudaPackagesFixedPoint;
+        spliceOutput = false;
       };
 in
 cudaPackages
