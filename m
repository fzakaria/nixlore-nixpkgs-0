From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blur-effect: fix `cmake-4` build
Date: Sat, 01 Nov 2025 06:57:39 +0000
Message-ID: <457469.patch.1204a9389a5b@nixpkgs.nixlore.dev>
In-Reply-To: <457469@nixpkgs.nixlore.dev>
References: <457469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457469/commits/1204a9389a5b9bb3dcc550402af40be456e238bb
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as https://hydra.nixos.org/build/310527669:

    CMake Error at CMakeLists.txt:1 (cmake_minimum_required):
      Compatibility with CMake < 3.5 has been removed from CMake.
---
 pkgs/by-name/bl/blur-effect/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/bl/blur-effect/package.nix b/pkgs/by-name/bl/blur-effect/package.nix
index b194a7884134..1330442ab55a 100644
--- a/pkgs/by-name/bl/blur-effect/package.nix
+++ b/pkgs/by-name/bl/blur-effect/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   pkg-config,
   cmake,
   gdk-pixbuf,
@@ -20,6 +21,16 @@ stdenv.mkDerivation rec {
     sha256 = "0cjw7iz0p7x1bi4vmwrivfidry5wlkgfgdl9wly88cm3z9ib98jj";
   };
 
+  patches = [
+    # Pull cmake-4 fix:
+    #   https://github.com/sonald/blur-effect/pull/7
+    (fetchpatch {
+      name = "cmake-4.patch";
+      url = "https://github.com/sonald/blur-effect/commit/76322ad8bd0e653726a6791eb8ebcc829cbb1b38.patch?full_index=1";
+      hash = "sha256-f0PBhfdrcLCZBzYx+j8+qIG9boW3S4CSyz+bS9vFKRc=";
+    })
+  ];
+
   nativeBuildInputs = [
     pkg-config
     cmake
