From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] hdf5-fortran: migrate to by-name
Date: Wed, 15 Apr 2026 13:27:14 +0000
Message-ID: <510302.patch.c94d98f5c4c6@nixpkgs.nixlore.dev>
In-Reply-To: <510302@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302/commits/c94d98f5c4c626ce64dc2f7a33c0418b5024f085
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-fortran/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix          |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-fortran/package.nix

diff --git a/pkgs/by-name/hd/hdf5-fortran/package.nix b/pkgs/by-name/hd/hdf5-fortran/package.nix
new file mode 100644
index 000000000000..2abf12d65b10
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran/package.nix
@@ -0,0 +1,11 @@
+{
+  hdf5,
+  ...
+}@args:
+
+hdf5.override (
+  {
+    fortranSupport = true;
+  }
+  // removeAttrs args [ "hdf5" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fdc5d3aa1f82..7fa20ea628a4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,8 +2519,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-fortran = hdf5.override { fortranSupport = true; };
-
   hdf5-fortran-mpi = hdf5.override {
     fortranSupport = true;
     mpiSupport = true;
