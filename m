From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] hdf5-cpp: migrate to by-name
Date: Wed, 15 Apr 2026 13:27:12 +0000
Message-ID: <510302.patch.9131c0470581@nixpkgs.nixlore.dev>
In-Reply-To: <510302@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302/commits/9131c04705815485157fa6d9d6d03cbb7afd7c31
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-cpp/package.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix      |  2 --
 2 files changed, 11 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-cpp/package.nix

diff --git a/pkgs/by-name/hd/hdf5-cpp/package.nix b/pkgs/by-name/hd/hdf5-cpp/package.nix
new file mode 100644
index 000000000000..06f8ba11392c
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-cpp/package.nix
@@ -0,0 +1,11 @@
+{
+  hdf5,
+  ...
+}@args:
+
+hdf5.override (
+  {
+    cppSupport = true;
+  }
+  // removeAttrs args [ "hdf5" ]
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 52003372b679..2f50422d3c82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2524,8 +2524,6 @@ with pkgs;
     cppSupport = false;
   };
 
-  hdf5-cpp = hdf5.override { cppSupport = true; };
-
   hdf5-fortran = hdf5.override { fortranSupport = true; };
 
   hdf5-fortran-mpi = hdf5.override {
