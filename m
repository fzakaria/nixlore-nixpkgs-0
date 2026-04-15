From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] hdf5-mpi: migrate to by-name
Date: Wed, 15 Apr 2026 13:27:13 +0000
Message-ID: <510302.patch.bc456b882577@nixpkgs.nixlore.dev>
In-Reply-To: <510302@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302/commits/bc456b882577e3e7e60e306b4f231f0439ed157d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-mpi/package.nix | 12 ++++++++++++
 pkgs/top-level/all-packages.nix      |  5 -----
 2 files changed, 12 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-mpi/package.nix

diff --git a/pkgs/by-name/hd/hdf5-mpi/package.nix b/pkgs/by-name/hd/hdf5-mpi/package.nix
new file mode 100644
index 000000000000..099ae31106f4
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-mpi/package.nix
@@ -0,0 +1,12 @@
+{
+  hdf5,
+  ...
+}@args:
+
+hdf5.override (
+  {
+    mpiSupport = true;
+    cppSupport = false;
+  }
+  // removeAttrs args [ "hdf5" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f50422d3c82..fdc5d3aa1f82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2519,11 +2519,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-mpi = hdf5.override {
-    mpiSupport = true;
-    cppSupport = false;
-  };
-
   hdf5-fortran = hdf5.override { fortranSupport = true; };
 
   hdf5-fortran-mpi = hdf5.override {
