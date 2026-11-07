From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] hdf5-fortran-mpi: move to pkgs/by-name/
Date: Sat, 07 Nov 2026 20:29:07 +0000
Message-ID: <584675.patch.dee27182f651@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/dee27182f651e23391ff3d3da2078d556b52e33c
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix | 21 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  6 ------
 2 files changed, 21 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-fortran-mpi/package.nix

diff --git a/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
new file mode 100644
index 000000000000..7a3b8912ee57
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-fortran-mpi/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  hdf5,
+  ...
+}@args:
+
+lib.pipe args [
+  (
+    attrs:
+    removeAttrs attrs [
+      "lib"
+      "hdf5"
+    ]
+  )
+  (lib.mergeAttrs {
+    fortranSupport = true;
+    mpiSupport = true;
+    cppSupport = false;
+  })
+  hdf5.override
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index dc072ca04a1f..bd7b61525c29 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2054,12 +2054,6 @@ with pkgs;
 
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
