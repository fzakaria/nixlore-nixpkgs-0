From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/31] romdirfs: move to by-name
Date: Thu, 21 Aug 2025 08:34:14 +0000
Message-ID: <435514.patch.c7a76b5e03a2@nixpkgs.nixlore.dev>
In-Reply-To: <435514@nixpkgs.nixlore.dev>
References: <435514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435514/commits/c7a76b5e03a28a14e4b11722f3c7427c93670f32
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/romdirfs/package.nix        | 35 +++++++++++++++++++++
 pkgs/tools/filesystems/romdirfs/default.nix | 35 ---------------------
 pkgs/top-level/all-packages.nix             |  4 ---
 3 files changed, 35 insertions(+), 39 deletions(-)
 create mode 100644 pkgs/by-name/ro/romdirfs/package.nix
 delete mode 100644 pkgs/tools/filesystems/romdirfs/default.nix

diff --git a/pkgs/by-name/ro/romdirfs/package.nix b/pkgs/by-name/ro/romdirfs/package.nix
new file mode 100644
index 000000000000..00b6543cc1ac
--- /dev/null
+++ b/pkgs/by-name/ro/romdirfs/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  gccStdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  fuse,
+}:
+
+gccStdenv.mkDerivation rec {
+  pname = "romdirfs";
+  version = "1.2";
+
+  src = fetchFromGitHub {
+    owner = "mlafeldt";
+    repo = "romdirfs";
+    rev = "v${version}";
+    sha256 = "1jbsmpklrycz5q86qmzvbz4iz2g5fvd7p9nca160aw2izwpws0g7";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+  buildInputs = [ fuse ];
+
+  meta = with lib; {
+    description = "FUSE for access Playstation 2 IOP IOPRP images and BIOS dumps";
+    homepage = "https://github.com/mlafeldt/romdirfs";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
+    maintainers = [ ];
+    mainProgram = "romdirfs";
+  };
+}
diff --git a/pkgs/tools/filesystems/romdirfs/default.nix b/pkgs/tools/filesystems/romdirfs/default.nix
deleted file mode 100644
index 387d17ce1861..000000000000
--- a/pkgs/tools/filesystems/romdirfs/default.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  fuse,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "romdirfs";
-  version = "1.2";
-
-  src = fetchFromGitHub {
-    owner = "mlafeldt";
-    repo = "romdirfs";
-    rev = "v${version}";
-    sha256 = "1jbsmpklrycz5q86qmzvbz4iz2g5fvd7p9nca160aw2izwpws0g7";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-  buildInputs = [ fuse ];
-
-  meta = with lib; {
-    description = "FUSE for access Playstation 2 IOP IOPRP images and BIOS dumps";
-    homepage = "https://github.com/mlafeldt/romdirfs";
-    license = licenses.gpl3;
-    platforms = platforms.unix;
-    maintainers = [ ];
-    mainProgram = "romdirfs";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 740443efc99b..24f9513fb205 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15691,10 +15691,6 @@ with pkgs;
 
   qtrvsim = libsForQt5.callPackage ../applications/science/computer-architecture/qtrvsim { };
 
-  romdirfs = callPackage ../tools/filesystems/romdirfs {
-    stdenv = gccStdenv;
-  };
-
   sail-riscv = callPackage ../applications/virtualization/sail-riscv {
     inherit (ocamlPackages) sail;
   };
