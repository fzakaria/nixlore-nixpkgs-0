From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] hdf5-cpp: move to pkgs/by-name/
Date: Sat, 07 Nov 2026 20:29:05 +0000
Message-ID: <584675.patch.c46720d9c714@nixpkgs.nixlore.dev>
In-Reply-To: <584675@nixpkgs.nixlore.dev>
References: <584675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584675/commits/c46720d9c7140915a125c1181bd35bded4bde7c4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5-cpp/package.nix | 19 +++++++++++++++++++
 pkgs/top-level/all-packages.nix      |  2 --
 2 files changed, 19 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/hd/hdf5-cpp/package.nix

diff --git a/pkgs/by-name/hd/hdf5-cpp/package.nix b/pkgs/by-name/hd/hdf5-cpp/package.nix
new file mode 100644
index 000000000000..0444172b70f6
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5-cpp/package.nix
@@ -0,0 +1,19 @@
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
+    cppSupport = true;
+  })
+  hdf5.override
+]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7a8e3fbda262..7b58a578b2e4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2054,8 +2054,6 @@ with pkgs;
 
   hareThirdParty = recurseIntoAttrs (callPackage ./hare-third-party.nix { });
 
-  hdf5-cpp = hdf5.override { cppSupport = true; };
-
   hdf5-fortran = hdf5.override { fortranSupport = true; };
 
   hdf5-fortran-mpi = hdf5.override {
