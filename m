From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] hdf5-mpi: move to pkgs/by-name/
Date: Sat, 07 Nov 2026 20:29:04 +0000
Message-ID: <584675.patch.e91540d563e9@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/e91540d563e9af4c58ae933d0132494e186a0861
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-mpi/package.nix | 20 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  5 -----
 2 files changed, 20 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-mpi/package.nix

diff --git a/pkgs/by-name/hd/hdf5-mpi/package.nix b/pkgs/by-name/hd/hdf5-mpi/package.nix
new file mode 100644
index 000000000000..cb8e6d312e3c
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-mpi/package.nix
@@ -0,0 +1,20 @@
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
+    mpiSupport = true;
+    cppSupport = false;
+  })
+  hdf5.override
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4f707ad22a46..7a8e3fbda262 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2054,11 +2054,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-mpi = hdf5.override {
-    mpiSupport = true;
-    cppSupport = false;
-  };
-
   hdf5-cpp = hdf5.override { cppSupport = true; };
 
   hdf5-fortran = hdf5.override { fortranSupport = true; };
