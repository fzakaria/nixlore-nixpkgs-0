From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netcdf-mpi: migrate override to by-name to reduce merge conflicts
Date: Tue, 24 Nov 2026 13:10:46 +0000
Message-ID: <592562.patch.5c739d598104@nixpkgs.nixlore.dev>
In-Reply-To: <592562@nixpkgs.nixlore.dev>
References: <592562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592562/commits/5c739d598104118c524b113e56df54e2b3561eeb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netcdf-mpi/package.nix | 21 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  4 ----
 2 files changed, 21 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/ne/netcdf-mpi/package.nix

diff --git a/pkgs/by-name/ne/netcdf-mpi/package.nix b/pkgs/by-name/ne/netcdf-mpi/package.nix
new file mode 100644
index 000000000000..496fb01d8079
--- /dev/null
+++ b/pkgs/by-name/ne/netcdf-mpi/package.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  netcdf,
+  hdf5-mpi,
+  ...
+}@args:
+
+lib.pipe args [
+  (
+    attrs:
+    removeAttrs attrs [
+      "lib"
+      "netcdf"
+      "hdf5-mpi"
+    ]
+  )
+  (lib.mergeAttrs {
+    hdf5 = hdf5-mpi.override { apiVersion = "v110"; };
+  })
+  netcdf.override
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1398d711535c..2625cfe9820f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2241,10 +2241,6 @@ with pkgs;
 
   maple-mono = recurseIntoAttrs (callPackage ../data/fonts/maple-font { });
 
-  netcdf-mpi = netcdf.override {
-    hdf5 = hdf5-mpi.override { apiVersion = "v110"; };
-  };
-
   ioskeley-mono = recurseIntoAttrs (callPackage ../data/fonts/ioskeley-mono { });
 
   netbox_4_7 = netbox;
