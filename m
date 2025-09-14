From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] msgpack: drop
Date: Sun, 14 Sep 2025 21:48:59 +0000
Message-ID: <443007.patch.a33f17931eb5@nixpkgs.nixlore.dev>
In-Reply-To: <443007@nixpkgs.nixlore.dev>
References: <443007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443007/commits/a33f17931eb5c485f030dc8ec8cd948a9a99a9fc
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the exact same library as `msgpack-c` and `msgpack-cxx`,
except it was split into separate C and C++ versions years ago and
our years‐old version of the old combined package doesn’t support
CMake 4.
---
 pkgs/by-name/ms/msgpack/generic.nix | 30 -----------------------------
 pkgs/by-name/ms/msgpack/package.nix | 15 ---------------
 pkgs/top-level/aliases.nix          |  1 +
 3 files changed, 1 insertion(+), 45 deletions(-)
 delete mode 100644 pkgs/by-name/ms/msgpack/generic.nix
 delete mode 100644 pkgs/by-name/ms/msgpack/package.nix

diff --git a/pkgs/by-name/ms/msgpack/generic.nix b/pkgs/by-name/ms/msgpack/generic.nix
deleted file mode 100644
index 0e966b6c63ff..000000000000
--- a/pkgs/by-name/ms/msgpack/generic.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  cmake,
-  version,
-  src,
-  patches ? [ ],
-  ...
-}:
-
-stdenv.mkDerivation {
-  pname = "msgpack";
-  inherit version;
-
-  inherit src patches;
-
-  nativeBuildInputs = [ cmake ];
-
-  cmakeFlags = lib.optional (
-    stdenv.hostPlatform != stdenv.buildPlatform
-  ) "-DMSGPACK_BUILD_EXAMPLES=OFF";
-
-  meta = with lib; {
-    description = "MessagePack implementation for C and C++";
-    homepage = "https://msgpack.org";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ redbaron ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/by-name/ms/msgpack/package.nix b/pkgs/by-name/ms/msgpack/package.nix
deleted file mode 100644
index 24ab0a74a511..000000000000
--- a/pkgs/by-name/ms/msgpack/package.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ callPackage, fetchFromGitHub, ... }@args:
-
-callPackage ./generic.nix (
-  args
-  // rec {
-    version = "3.3.0";
-
-    src = fetchFromGitHub {
-      owner = "msgpack";
-      repo = "msgpack-c";
-      rev = "cpp-${version}";
-      sha256 = "02dxgzxlwn8g9ca2j4m0rjvdq1k2iciy6ickj615daz5w8pcjajd";
-    };
-  }
-)
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b77212deae62..390d8c6fd0bd 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1707,6 +1707,7 @@ mapAliases {
   mq-cli = throw "'mq-cli' has been removed due to lack of upstream maintenance"; # Added 2025-01-25
   mrkd = throw "'mrkd' has been removed as it is unmaintained since 2021"; # Added 2024-12-21
   msp430NewlibCross = msp430Newlib; # Added 2024-09-06
+  msgpack = throw "msgpack has been split into msgpack-c and msgpack-cxx"; # Added 2025-09-14
   mumps_par = lib.warnOnInstantiate "mumps_par has been renamed to mumps-mpi" mumps-mpi; # Added 2025-05-07
   mupdf_1_17 = throw "'mupdf_1_17' has been removed due to being outdated and insecure. Consider using 'mupdf' instead."; # Added 2024-08-22
   music-player = throw "'music-player' has been removed due to lack of maintenance upstream. Consider using 'fum' or 'termusic' instead."; # Added 2025-05-02
