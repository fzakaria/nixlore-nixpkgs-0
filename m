From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cdrkit: apply patch for cmake 4
Date: Sat, 20 Sep 2025 08:08:39 +0000
Message-ID: <444560.patch.6b97ee62eb60@nixpkgs.nixlore.dev>
In-Reply-To: <444560@nixpkgs.nixlore.dev>
References: <444560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444560/commits/6b97ee62eb6000250b9fc5ebdb2e6b9feee22345
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrkit/cmake-4.patch | 9 +++++++++
 pkgs/by-name/cd/cdrkit/package.nix   | 4 ++++
 2 files changed, 13 insertions(+)
 create mode 100644 pkgs/by-name/cd/cdrkit/cmake-4.patch

diff --git a/pkgs/by-name/cd/cdrkit/cmake-4.patch b/pkgs/by-name/cd/cdrkit/cmake-4.patch
new file mode 100644
index 000000000000..ce46355e8e6d
--- /dev/null
+++ b/pkgs/by-name/cd/cdrkit/cmake-4.patch
@@ -0,0 +1,9 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 57edba6..f28af86 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1,3 +1,4 @@
++CMAKE_MINIMUM_REQUIRED(VERSION 3.10)
+ PROJECT (cdrkit C)
+ SUBDIRS(include genisoimage wodim libedc libhfs_iso libparanoia icedax libusal librols libunls readom netscsid 3rd-party/dirsplit)
+ 
diff --git a/pkgs/by-name/cd/cdrkit/package.nix b/pkgs/by-name/cd/cdrkit/package.nix
index 604a502e464c..7a98a58240ae 100644
--- a/pkgs/by-name/cd/cdrkit/package.nix
+++ b/pkgs/by-name/cd/cdrkit/package.nix
@@ -22,6 +22,10 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-oOqvSA2MAURf0YOrWM5Ft6Ln43gXw7SEvNxxRrDs8sI=";
   };
 
+  patches = [
+    ./cmake-4.patch
+  ];
+
   nativeBuildInputs = [
     cmake
     quilt
