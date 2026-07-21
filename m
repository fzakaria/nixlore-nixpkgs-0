From: "Chris Hall" <followingthepath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: remove old assert on mutually exclusive cpp/mpi, allowing users to override
Date: Tue, 21 Jul 2026 19:48:35 +0000
Message-ID: <544321.patch.0deb6319afdd@nixpkgs.nixlore.dev>
In-Reply-To: <544321@nixpkgs.nixlore.dev>
References: <544321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544321/commits/0deb6319afdddc7e598947c382ca7b3812151cd4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1f6eba8e14ce902c21f4c512cf8a5b42832d77ff)
---
 pkgs/tools/misc/hdf5/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 2b336f722305..f4233cfbe321 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -24,10 +24,6 @@
   python3,
 }:
 
-# cpp and mpi options are mutually exclusive
-# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
-assert !cppSupport || !mpiSupport;
-
 let
   inherit (lib) optional optionals;
 in
