From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dart.fvp: drop
Date: Tue, 26 Aug 2025 21:47:47 +0000
Message-ID: <437300.patch.4b4bc20c3aaa@nixpkgs.nixlore.dev>
In-Reply-To: <437300@nixpkgs.nixlore.dev>
References: <437300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437300/commits/4b4bc20c3aaa101d0fce4339c1ffaac2fb186e7a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/package-source-builders/default.nix  |  1 -
 .../package-source-builders/fvp/default.nix   | 26 -------------------
 2 files changed, 27 deletions(-)
 delete mode 100644 pkgs/development/compilers/dart/package-source-builders/fvp/default.nix

diff --git a/pkgs/development/compilers/dart/package-source-builders/default.nix b/pkgs/development/compilers/dart/package-source-builders/default.nix
index 707e890d90cf..a571f9e0acb9 100644
--- a/pkgs/development/compilers/dart/package-source-builders/default.nix
+++ b/pkgs/development/compilers/dart/package-source-builders/default.nix
@@ -7,7 +7,6 @@
   flutter_secure_storage_linux = callPackage ./flutter-secure-storage-linux { };
   flutter_vodozemac = callPackage ./flutter_vodozemac { };
   flutter_volume_controller = callPackage ./flutter_volume_controller { };
-  fvp = callPackage ./fvp { };
   handy_window = callPackage ./handy-window { };
   matrix = callPackage ./matrix { };
   media_kit_libs_linux = callPackage ./media_kit_libs_linux { };
diff --git a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix b/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
deleted file mode 100644
index 4c5c13d12f11..000000000000
--- a/pkgs/development/compilers/dart/package-source-builders/fvp/default.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  stdenv,
-  mdk-sdk,
-}:
-
-{ version, src, ... }:
-
-stdenv.mkDerivation rec {
-  pname = "fvp";
-  inherit version src;
-  inherit (src) passthru;
-
-  postPatch = ''
-    sed -i 's|.*libc++.so.1.*|${mdk-sdk}/lib/libc++.so.1|' ./linux/CMakeLists.txt
-    substituteInPlace ./linux/CMakeLists.txt \
-      --replace-fail "fvp_setup_deps()" "include(${mdk-sdk}/lib/cmake/FindMDK.cmake)"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    cp -r . $out
-
-    runHook postInstall
-  '';
-}
