From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] biblesync: fix `cmake-4` build
Date: Fri, 31 Oct 2025 21:12:00 +0000
Message-ID: <457353.patch.ad01a42c4456@nixpkgs.nixlore.dev>
In-Reply-To: <457353@nixpkgs.nixlore.dev>
References: <457353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457353/commits/ad01a42c44560581b9e52ed3bdf26a39d67c787b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as
https://hydra.nixos.org/build/310527048:

    CMake Error at CMakeLists.txt:11 (CMAKE_MINIMUM_REQUIRED):
      Compatibility with CMake < 3.5 has been removed from CMake.

THe change pulls upstream fix as is.
---
 pkgs/by-name/bi/biblesync/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/bi/biblesync/package.nix b/pkgs/by-name/bi/biblesync/package.nix
index 486244f71329..58201c9ea269 100644
--- a/pkgs/by-name/bi/biblesync/package.nix
+++ b/pkgs/by-name/bi/biblesync/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   cmake,
   libuuid,
@@ -19,6 +20,15 @@ stdenv.mkDerivation rec {
     sha256 = "0prmd12jq2cjdhsph5v89y38j7hhd51dr3r1hivgkhczr3m5hf4s";
   };
 
+  patches = [
+    # Fix cmake-4 support
+    (fetchpatch {
+      name = "cmake-4.patch";
+      url = "https://github.com/karlkleinpaste/biblesync/commit/4b00f9fd3d0c858947eee18206ef44f9f6bd2283.patch?full_index=1";
+      hash = "sha256-CVYhYBDneLN3Ogvye01EQCc9zxjSwaKBzk1fBaKINug=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
