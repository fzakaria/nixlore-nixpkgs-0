From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hh-suite: migrate to by-name
Date: Thu, 09 Jul 2026 20:24:03 +0000
Message-ID: <540101.patch.068f09b80eaa@nixpkgs.nixlore.dev>
In-Reply-To: <540101@nixpkgs.nixlore.dev>
References: <540101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540101/commits/068f09b80eaa15211e07d7ff61baee3444b133ff
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/hh-suite/default.nix      | 61 -------------------
 pkgs/by-name/hh/hh-suite/package.nix          | 61 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 61 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/hh-suite/default.nix
 create mode 100644 pkgs/by-name/hh/hh-suite/package.nix

diff --git a/pkgs/applications/science/biology/hh-suite/default.nix b/pkgs/applications/science/biology/hh-suite/default.nix
deleted file mode 100644
index 0cda352af86e..000000000000
--- a/pkgs/applications/science/biology/hh-suite/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  xxd,
-  enableMpi ? false,
-  mpi,
-  llvmPackages,
-}:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hh-suite";
-  version = "3.3.0";
-
-  src = fetchFromGitHub {
-    owner = "soedinglab";
-    repo = "hh-suite";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-kjNqJddioCZoh/cZL3YNplweIGopWIGzCYQOnKDqZmw=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  patches = [
-    # Should be removable as soon as this upstream PR is merged: https://github.com/soedinglab/hh-suite/pull/357
-    (fetchpatch {
-      name = "fix-gcc13-build-issues.patch";
-      url = "https://github.com/soedinglab/hh-suite/commit/cec47cba5dcd580e668b1ee507c9282fbdc8e7d7.patch";
-      hash = "sha256-Msdmj9l8voPYXK0SSwUA6mEbFLBhTjjE/Kjp0VL4Kf4=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    xxd
-  ];
-  cmakeFlags =
-    lib.optional stdenv.hostPlatform.isx86 "-DHAVE_SSE2=1"
-    ++ lib.optional stdenv.hostPlatform.isAarch "-DHAVE_ARM8=1"
-    ++ lib.optional stdenv.hostPlatform.avx2Support "-DHAVE_AVX2=1"
-    ++ lib.optional stdenv.hostPlatform.sse4_1Support "-DHAVE_SSE4_1=1";
-
-  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp ++ lib.optional enableMpi mpi;
-
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
-    substituteInPlace lib/ffindex/CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
-  '';
-
-  meta = {
-    description = "Remote protein homology detection suite";
-    homepage = "https://github.com/soedinglab/hh-suite";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ natsukium ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/hh/hh-suite/package.nix b/pkgs/by-name/hh/hh-suite/package.nix
new file mode 100644
index 000000000000..0cda352af86e
--- /dev/null
+++ b/pkgs/by-name/hh/hh-suite/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  cmake,
+  xxd,
+  enableMpi ? false,
+  mpi,
+  llvmPackages,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hh-suite";
+  version = "3.3.0";
+
+  src = fetchFromGitHub {
+    owner = "soedinglab";
+    repo = "hh-suite";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kjNqJddioCZoh/cZL3YNplweIGopWIGzCYQOnKDqZmw=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  patches = [
+    # Should be removable as soon as this upstream PR is merged: https://github.com/soedinglab/hh-suite/pull/357
+    (fetchpatch {
+      name = "fix-gcc13-build-issues.patch";
+      url = "https://github.com/soedinglab/hh-suite/commit/cec47cba5dcd580e668b1ee507c9282fbdc8e7d7.patch";
+      hash = "sha256-Msdmj9l8voPYXK0SSwUA6mEbFLBhTjjE/Kjp0VL4Kf4=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    xxd
+  ];
+  cmakeFlags =
+    lib.optional stdenv.hostPlatform.isx86 "-DHAVE_SSE2=1"
+    ++ lib.optional stdenv.hostPlatform.isAarch "-DHAVE_ARM8=1"
+    ++ lib.optional stdenv.hostPlatform.avx2Support "-DHAVE_AVX2=1"
+    ++ lib.optional stdenv.hostPlatform.sse4_1Support "-DHAVE_SSE4_1=1";
+
+  buildInputs = lib.optional stdenv.cc.isClang llvmPackages.openmp ++ lib.optional enableMpi mpi;
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12)" "cmake_minimum_required(VERSION 3.10)"
+    substituteInPlace lib/ffindex/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.8.12 FATAL_ERROR)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  meta = {
+    description = "Remote protein homology detection suite";
+    homepage = "https://github.com/soedinglab/hh-suite";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ natsukium ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af60b2b5c5dd..315a9582a977 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10322,8 +10322,6 @@ with pkgs;
 
   deep-translator = with python3Packages; toPythonApplication deep-translator;
 
-  hh-suite = callPackage ../applications/science/biology/hh-suite { };
-
   nest-mpi = nest.override { withMpi = true; };
 
   neuron-mpi = neuron.override { useMpi = true; };
