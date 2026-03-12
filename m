From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] watchman: 2026.01.19.00 -> 2026.03.16.00
Date: Thu, 12 Mar 2026 15:29:15 +0000
Message-ID: <499286.patch.3220ce29aaa1@nixpkgs.nixlore.dev>
In-Reply-To: <499286@nixpkgs.nixlore.dev>
References: <499286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499286/commits/3220ce29aaa1beccaa8452340f910e1fc0146568
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/watchman/glog-0.7.patch | 21 ---------------------
 pkgs/by-name/wa/watchman/package.nix    |  8 ++------
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/wa/watchman/glog-0.7.patch

diff --git a/pkgs/by-name/wa/watchman/glog-0.7.patch b/pkgs/by-name/wa/watchman/glog-0.7.patch
deleted file mode 100644
index 30eaa67b424e..000000000000
--- a/pkgs/by-name/wa/watchman/glog-0.7.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index dd6eec3320..ee74ab0008 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -333,7 +333,7 @@
- find_package(Gflags REQUIRED)
- include_directories(SYSTEM ${GFLAGS_INCLUDE_DIR})
- 
--find_package(Glog REQUIRED)
-+find_package(Glog CONFIG REQUIRED)
- add_compile_definitions(GLOG_NO_ABBREVIATED_SEVERITIES)
- 
- # We indirectly depend on boost.  This logic needs to match
-@@ -479,7 +479,6 @@
- )
- target_include_directories(third_party_deps INTERFACE
-   ${FOLLY_INCLUDE_DIR}
--  ${GLOG_INCLUDE_DIR}
-   ${GFLAGS_INCLUDE_DIR}
-   ${Boost_INCLUDE_DIRS}
- )
diff --git a/pkgs/by-name/wa/watchman/package.nix b/pkgs/by-name/wa/watchman/package.nix
index af8badd634dd..65e90a8993d0 100644
--- a/pkgs/by-name/wa/watchman/package.nix
+++ b/pkgs/by-name/wa/watchman/package.nix
@@ -30,19 +30,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "watchman";
-  version = "2026.01.19.00";
+  version = "2026.03.16.00";
 
   src = fetchFromGitHub {
     owner = "facebook";
     repo = "watchman";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Eh7IHYEavgVd2p+r1PzQrAdqPD5FlYiTp4TCon55byE=";
+    hash = "sha256-Ncys548lwB758+UztE1my8lyzruBDHuFXYeVzKyh7mo=";
   };
 
-  patches = [
-    ./glog-0.7.patch
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
