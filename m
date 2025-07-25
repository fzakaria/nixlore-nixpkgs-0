From: "Mona Mayrhofer" <mona.mayrhofer@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracy: 0.11.1 -> 0.12.2
Date: Fri, 25 Jul 2025 15:01:11 +0000
Message-ID: <428369.patch.2e38aa1b3e3b@nixpkgs.nixlore.dev>
In-Reply-To: <428369@nixpkgs.nixlore.dev>
References: <428369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428369/commits/2e38aa1b3e3b78ff2369fed02ac7bb880c4b3920
X-GitHub-Login: MonaMayrhofer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 pkgs/by-name/tr/tracy/cpm-dependencies.nix | 100 +++++++++++++++++++++
 pkgs/by-name/tr/tracy/cpm-no-hash.patch    |  18 ++++
 pkgs/by-name/tr/tracy/no-git.patch         |  13 +++
 pkgs/by-name/tr/tracy/package.nix          |  70 ++++++++++++---
 4 files changed, 187 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/by-name/tr/tracy/cpm-dependencies.nix
 create mode 100644 pkgs/by-name/tr/tracy/cpm-no-hash.patch
 create mode 100644 pkgs/by-name/tr/tracy/no-git.patch

diff --git a/pkgs/by-name/tr/tracy/cpm-dependencies.nix b/pkgs/by-name/tr/tracy/cpm-dependencies.nix
new file mode 100644
index 000000000000..56853be9817f
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/cpm-dependencies.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  fetchFromGitHub,
+  fetchurl,
+  fetchFromGitLab,
+  runCommand,
+}:
+let
+  # List of all the dependencies that get fetched via CPM during the configure phase
+  # This was obtained by repeatedly running `nix build` and looking for
+  # messages like these in the logs:
+  # CPM: Adding package zstd@1.5.7 (v1.5.7 to /build/source/cpm_source_cache/zstd/dfd2e0b6e613dcf44911302708e636a8aee527d2)
+  #
+  # If we pass git into nativeBuildDependencies and disable the no git patch, then the build logs also tell us
+  # the repository that CPM tries to download the sources from
+  cpmDeps = [
+    {
+      name = "zstd";
+      src = fetchFromGitHub {
+        owner = "facebook";
+        repo = "zstd";
+        rev = "v1.5.7";
+        hash = "sha256-tNFWIT9ydfozB8dWcmTMuZLCQmQudTFJIkSr0aG7S44=";
+      };
+    }
+    {
+      name = "imgui";
+      src = fetchFromGitHub {
+        owner = "ocornut";
+        repo = "imgui";
+        rev = "v1.91.9b-docking";
+        hash = "sha256-mQOJ6jCN+7VopgZ61yzaCnt4R1QLrW7+47xxMhFRHLQ=";
+      };
+    }
+    {
+      name = "nfd";
+      src = fetchFromGitHub {
+        owner = "btzy";
+        repo = "nativefiledialog-extended";
+        rev = "v1.2.1";
+        hash = "sha256-GwT42lMZAAKSJpUJE6MYOpSLKUD5o9nSe9lcsoeXgJY=";
+      };
+    }
+    {
+      name = "ppqsort";
+      src = fetchFromGitHub {
+        owner = "GabTux";
+        repo = "PPQSort";
+        rev = "v1.0.5";
+        hash = "sha256-EMZVI/uyzwX5637/rdZuMZoql5FTrsx0ESJMdLVDmfk=";
+      };
+    }
+    {
+      name = "capstone";
+      src = fetchFromGitHub {
+        owner = "capstone-engine";
+        repo = "capstone";
+        rev = "6.0.0-Alpha1";
+        hash = "sha256-oKRu3P1inWueEMIpL0uI2ayCMHZ9FIVotil4sqwLqH4=";
+      };
+    }
+    {
+      name = "packageproject.cmake";
+      # Transitive from PPQSort
+      src = fetchFromGitHub {
+        owner = "TheLartians";
+        repo = "PackageProject.cmake";
+        rev = "v1.11.1";
+        hash = "sha256-E7WZSYDlss5bidbiWL1uX41Oh6JxBRtfhYsFU19kzIw=";
+      };
+    }
+    {
+      name = "wayland-protocols";
+      src = fetchFromGitLab {
+        owner = "wayland";
+        repo = "wayland-protocols";
+        rev = "1.37";
+        domain = "gitlab.freedesktop.org";
+        hash = "sha256-ryyv1RZqpwev1UoXRlV8P1ujJUz4m3sR89iEPaLYSZ4=";
+      };
+    }
+  ];
+
+  # Weird CPM Dep where ppqsort uses cpm to manage cpm itself
+  cpmDep = fetchurl {
+    url = "https://github.com/cpm-cmake/CPM.cmake/releases/download/v0.38.7/CPM.cmake";
+    hash = "sha256-g+XrcbK7uLHyrTjxlQKHoFdiTjhcI49gh/lM38RK+cU=";
+  };
+  # Combine all the dependencies into the cpm source cache, that gets copied into the build directory
+in
+runCommand "cpm-source-cache" { } (
+  ''
+    mkdir -p $out/cpm
+    cp --no-preserve=mode -r ${cpmDep} $out/cpm/CPM_0.38.7.cmake
+  ''
+  + (lib.strings.concatMapStringsSep "\n" (dep: ''
+    mkdir -p $out/${dep.name}/NIX_ORIGIN_HASH_STUB
+    cp --no-preserve=mode -r ${dep.src}/. $out/${dep.name}/NIX_ORIGIN_HASH_STUB
+  '') cpmDeps)
+)
diff --git a/pkgs/by-name/tr/tracy/cpm-no-hash.patch b/pkgs/by-name/tr/tracy/cpm-no-hash.patch
new file mode 100644
index 000000000000..d47d4e3ce62c
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/cpm-no-hash.patch
@@ -0,0 +1,18 @@
+diff --git a/cmake/CPM.cmake b/cmake/CPM.cmake
+index c1c05320..91fb3417 100644
+--- a/cmake/CPM.cmake
++++ b/cmake/CPM.cmake
+@@ -778,11 +778,9 @@ function(CPMAddPackage)
+       # Application set a custom unique directory name
+       set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/${CPM_ARGS_CUSTOM_CACHE_KEY})
+     elseif(CPM_USE_NAMED_CACHE_DIRECTORIES)
+-      string(SHA1 origin_hash "${origin_parameters};NEW_CACHE_STRUCTURE_TAG")
+-      set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/${origin_hash}/${CPM_ARGS_NAME})
++      set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/NIX_ORIGIN_HASH_STUB/${CPM_ARGS_NAME})
+     else()
+-      string(SHA1 origin_hash "${origin_parameters}")
+-      set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/${origin_hash})
++      set(download_directory ${CPM_SOURCE_CACHE}/${lower_case_name}/NIX_ORIGIN_HASH_STUB)
+     endif()
+     # Expand `download_directory` relative path. This is important because EXISTS doesn't work for
+     # relative paths.
diff --git a/pkgs/by-name/tr/tracy/no-git.patch b/pkgs/by-name/tr/tracy/no-git.patch
new file mode 100644
index 000000000000..57720b5ed443
--- /dev/null
+++ b/pkgs/by-name/tr/tracy/no-git.patch
@@ -0,0 +1,13 @@
+diff --git a/cmake/CPM.cmake b/cmake/CPM.cmake
+index c1c05320..6a551481 100644
+--- a/cmake/CPM.cmake
++++ b/cmake/CPM.cmake
+@@ -405,8 +405,6 @@ endfunction()
+ # Check that the working directory for a git repo is clean
+ function(cpm_check_git_working_dir_is_clean repoPath gitTag isClean)
+ 
+-  find_package(Git REQUIRED)
+-
+   if(NOT GIT_EXECUTABLE)
+     # No git executable, assume directory is clean
+     set(${isClean}
\ No newline at end of file
diff --git a/pkgs/by-name/tr/tracy/package.nix b/pkgs/by-name/tr/tracy/package.nix
index 8277793d3b25..49c4382e5bb6 100644
--- a/pkgs/by-name/tr/tracy/package.nix
+++ b/pkgs/by-name/tr/tracy/package.nix
@@ -2,13 +2,15 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchFromGitLab,
+  runCommand,
+  fetchurl,
 
   cmake,
   ninja,
   pkg-config,
   wayland-scanner,
 
-  capstone,
   dbus,
   freetype,
   glfw,
@@ -21,25 +23,65 @@
   libglvnd,
   libxkbcommon,
   wayland,
-  wayland-protocols,
+  libffi,
 }:
 
 assert withGtkFileSelector -> stdenv.hostPlatform.isLinux;
 
-stdenv.mkDerivation rec {
+let
+  cpmSourceCache = import ./cpm-dependencies.nix {
+    inherit
+      lib
+      fetchFromGitHub
+      fetchurl
+      fetchFromGitLab
+      runCommand
+      ;
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = if withWayland then "tracy-wayland" else "tracy-glfw";
-  version = "0.11.1";
+  version = "0.12.2";
 
   src = fetchFromGitHub {
     owner = "wolfpld";
     repo = "tracy";
-    rev = "v${version}";
-    hash = "sha256-HofqYJT1srDJ6Y1f18h7xtAbI/Gvvz0t9f0wBNnOZK8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-voHql8ETnrUMef14LYduKI+0LpdnCFsvpt8B6M/ZNmc=";
   };
 
-  patches = lib.optional (
-    stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11"
-  ) ./dont-use-the-uniformtypeidentifiers-framework.patch;
+  patches = [
+    # CPM uses hashes in its cache directory, that include things like the absolute path to the `patch` command.
+    # We cannot reasonably reconstruct that hash - therefore we simply replace all the hashes with "NIX_ORIGIN_HASH_STUB".
+    ./cpm-no-hash.patch
+
+    # CPM requires git to download the dependencies. We don't allow CPM to download the dependencies, and remove the git dependency
+    ./no-git.patch
+  ]
+  ++
+    lib.optionals
+      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinMinVersion "11")
+      [
+        ./dont-use-the-uniformtypeidentifiers-framework.patch
+      ];
+
+  postUnpack =
+    # Copy the CPM source cache to a directory where cpm expects it
+    ''
+      mkdir -p $sourceRoot/cpm_source_cache
+      cp -r --no-preserve=mode ${cpmSourceCache}/. $sourceRoot/cpm_source_cache
+    ''
+    # Darwin's sandbox requires explicit write permissions for CPM to manage the cache
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      chmod -R u+w $sourceRoot/cpm_source_cache
+    ''
+    # Manually apply the patches, that would have been applied to the downloaded source
+    # We need to do that here, because in the cpmSourceCache we don't know about these patches yet
+    + ''
+      patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-emscripten.patch
+      patch -d $sourceRoot/cpm_source_cache/imgui/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/imgui-loader.patch
+      patch -d $sourceRoot/cpm_source_cache/ppqsort/NIX_ORIGIN_HASH_STUB/ -p1 < $sourceRoot/cmake/ppqsort-nodebug.patch
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -50,8 +92,8 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.cc.isClang [ stdenv.cc.cc.libllvm ];
 
   buildInputs = [
-    capstone
     freetype
+    libffi
     onetbb
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && withGtkFileSelector) [ gtk3 ]
@@ -60,15 +102,15 @@ stdenv.mkDerivation rec {
     libglvnd
     libxkbcommon
     wayland
-    wayland-protocols
   ]
   ++ lib.optionals (stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && !withWayland)) [
     glfw
   ];
 
   cmakeFlags = [
-    "-DDOWNLOAD_CAPSTONE=off"
-    "-DTRACY_STATIC=off"
+    (lib.cmakeBool "DOWNLOAD_CAPSTONE" false)
+    (lib.cmakeBool "TRACY_STATIC" false)
+    (lib.cmakeFeature "CPM_SOURCE_CACHE" "/build/source/cpm_source_cache")
   ]
   ++ lib.optional (stdenv.hostPlatform.isLinux && withGtkFileSelector) "-DGTK_FILESELECTOR=ON"
   ++ lib.optional (stdenv.hostPlatform.isLinux && !withWayland) "-DLEGACY=on";
@@ -127,4 +169,4 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux ++ lib.optionals (!withWayland) platforms.darwin;
   };
-}
+})
