From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] hdf5-fortran-mpi: migrate to by-name
Date: Wed, 15 Apr 2026 13:27:15 +0000
Message-ID: <510302.patch.3d295c0c5042@nixpkgs.nixlore.dev>
In-Reply-To: <510302@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302/commits/3d295c0c504216d747b494dc3856827bea372a51
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix | 13 +++++++++++++
 pkgs/top-level/all-packages.nix              |  6 ------
 2 files changed, 13 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix

diff --git a/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
new file mode 100644
index 000000000000..b2dde1551566
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
@@ -0,0 +1,13 @@
+{
+  hdf5,
+  ...
+}@args:
+
+hdf5.override (
+  {
+    fortranSupport = true;
+    mpiSupport = true;
+    cppSupport = false;
+  }
+  // removeAttrs args [ "hdf5" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7fa20ea628a4..7c3131687cdd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,12 +2519,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-fortran-mpi = hdf5.override {
-    fortranSupport = true;
-    mpiSupport = true;
-    cppSupport = false;
-  };
-
   hdf5-threadsafe = hdf5.override {
     cppSupport = false;
     threadsafe = true;
