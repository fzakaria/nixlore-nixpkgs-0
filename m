From: "Leona Maroni" <lm@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] percona-xtrabackup_9_7: init at 9.7.2-2
Date: Wed, 25 Nov 2026 11:00:59 +0000
Message-ID: <592987.patch.0b588da75a21@nixpkgs.nixlore.dev>
In-Reply-To: <592987@nixpkgs.nixlore.dev>
References: <592987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592987/commits/0b588da75a2123161a6b1969feb65e117baa4418
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a04672245fa9b0e09be62341a0f9f8328fd6982e)
---
 pkgs/tools/backup/percona-xtrabackup/9_7.nix  | 17 ++++++++++++++++
 .../backup/percona-xtrabackup/default.nix     |  1 +
 .../backup/percona-xtrabackup/generic.nix     | 20 ++++++++++++++-----
 pkgs/top-level/all-packages.nix               |  1 +
 4 files changed, 34 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/tools/backup/percona-xtrabackup/9_7.nix

diff --git a/pkgs/tools/backup/percona-xtrabackup/9_7.nix b/pkgs/tools/backup/percona-xtrabackup/9_7.nix
new file mode 100644
index 000000000000..633989d526e4
--- /dev/null
+++ b/pkgs/tools/backup/percona-xtrabackup/9_7.nix
@@ -0,0 +1,17 @@
+{ callPackage, fetchpatch, ... }@args:
+
+callPackage ./generic.nix (
+  args
+  // {
+    version = "9.7.2-2";
+    hash = "sha256-ZswQ8gAtjP55QtCZSa0R9+OUqx3IQMBMBxuqeYB6VNg=";
+
+    # includes https://github.com/Percona-Lab/libkmip.git
+    fetchSubmodules = true;
+
+    extraPatches = [
+    ];
+
+    extraPostInstall = "";
+  }
+)
diff --git a/pkgs/tools/backup/percona-xtrabackup/default.nix b/pkgs/tools/backup/percona-xtrabackup/default.nix
index 59c66c979333..cab1d8a3f839 100644
--- a/pkgs/tools/backup/percona-xtrabackup/default.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/default.nix
@@ -1,4 +1,5 @@
 pkgs: {
   percona-xtrabackup_8_4 = pkgs.callPackage ./8_4.nix { };
+  percona-xtrabackup_9_7 = pkgs.callPackage ./9_7.nix { };
   percona-xtrabackup = pkgs.percona-xtrabackup_8_4;
 }
diff --git a/pkgs/tools/backup/percona-xtrabackup/generic.nix b/pkgs/tools/backup/percona-xtrabackup/generic.nix
index 89b729af007e..35c53045df17 100644
--- a/pkgs/tools/backup/percona-xtrabackup/generic.nix
+++ b/pkgs/tools/backup/percona-xtrabackup/generic.nix
@@ -15,6 +15,7 @@
   libevent,
   libgcrypt,
   libgpg-error,
+  libtirpc,
   lz4,
   icu,
   ncurses,
@@ -74,11 +75,17 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     zstd
   ]
-  ++ (with perlPackages; [
-    perl
-    DBI
-    DBDmysql
-  ]);
+  ++ (
+    with perlPackages;
+    [
+      perl
+      DBI
+      DBDmysql
+    ]
+    ++ lib.optionals (lib.versionAtLeast version "9.7") [
+      libtirpc
+    ]
+  );
 
   patches = extraPatches;
 
@@ -99,6 +106,9 @@ stdenv.mkDerivation (finalAttrs: {
     "-DWITH_ZSTD=system"
     "-DWITH_VALGRIND=ON"
     "-DWITH_MAN_PAGES=OFF"
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "9.7") [
+    "-DWITH_TIRPC=system"
   ];
 
   postInstall = ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7c08b2480ee3..c45005691f32 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2385,6 +2385,7 @@ with pkgs;
     percona-server
     ;
   inherit (import ../tools/backup/percona-xtrabackup pkgs)
+    percona-xtrabackup_9_7
     percona-xtrabackup_8_4
     percona-xtrabackup
     ;
