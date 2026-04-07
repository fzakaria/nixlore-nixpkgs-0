From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceres-solver: remove never false assert
Date: Tue, 07 Apr 2026 03:56:25 +0000
Message-ID: <507471.patch.bd88faa85cbf@nixpkgs.nixlore.dev>
In-Reply-To: <507471@nixpkgs.nixlore.dev>
References: <507471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507471/commits/bd88faa85cbf6334677c633409bc77b72fe3cc56
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceres-solver/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
index 55263889fcbc..197a6cc43c6d 100644
--- a/pkgs/by-name/ce/ceres-solver/package.nix
+++ b/pkgs/by-name/ce/ceres-solver/package.nix
@@ -14,9 +14,6 @@
   withBlas ? true,
 }:
 
-# gflags is required to run tests
-assert runTests -> gflags != null;
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "ceres-solver";
   version = "2.1.0";
