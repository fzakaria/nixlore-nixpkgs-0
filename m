From: "Chris Hall" <followingthepath@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hdf5: remove old assert on mutually exclusive cpp/mpi, allowing users to override
Date: Tue, 09 Sep 2025 02:21:53 +0000
Message-ID: <441362.patch.1f6eba8e14ce@nixpkgs.nixlore.dev>
In-Reply-To: <441362@nixpkgs.nixlore.dev>
References: <441362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441362/commits/1f6eba8e14ce902c21f4c512cf8a5b42832d77ff
X-GitHub-Login: chrisosaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/hdf5/default.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
index 5ffe4f810dcd..a0d391406c1e 100644
--- a/pkgs/tools/misc/hdf5/default.nix
+++ b/pkgs/tools/misc/hdf5/default.nix
@@ -22,10 +22,6 @@
   python3,
 }:
 
-# cpp and mpi options are mutually exclusive
-# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
-assert !cppSupport || !mpiSupport;
-
 let
   inherit (lib) optional optionals;
 in
