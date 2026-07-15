From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <niklas@benaco.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: Override arrow-cpp 24 -> 23 to fix build. Fixes #542206
Date: Wed, 15 Jul 2026 20:28:34 +0000
Message-ID: <542348.patch.55c33258c024@nixpkgs.nixlore.dev>
In-Reply-To: <542348@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348/commits/55c33258c024128fb6d3b191e7a8d0e41a0df2ca
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/arrow-cpp.nix | 21 +++++++++++++++++++++
 pkgs/by-name/ce/ceph/ceph.nix      |  6 +++---
 pkgs/by-name/ce/ceph/scope.nix     |  6 ++++++
 3 files changed, 30 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/ce/ceph/arrow-cpp.nix

diff --git a/pkgs/by-name/ce/ceph/arrow-cpp.nix b/pkgs/by-name/ce/ceph/arrow-cpp.nix
new file mode 100644
index 000000000000..f6571fe5c2f7
--- /dev/null
+++ b/pkgs/by-name/ce/ceph/arrow-cpp.nix
@@ -0,0 +1,21 @@
+{
+  arrow-cpp,
+  fetchFromGitHub,
+}:
+
+# Ceph's `s3select` code (`src/s3select`) includes `arrow/util/span.h`, which
+# `arrow-cpp` removed in version 24.0.0 in favour of `std::span`:
+#     https://github.com/apache/arrow/pull/49492
+# This broke the Ceph build once nixpkgs' `arrow-cpp` was bumped to 24.0.0:
+#     https://github.com/NixOS/nixpkgs/issues/542206
+# There is no upstream Ceph fix available yet, so we vendor the last `arrow-cpp`
+# version that still ships `arrow/util/span.h` (23.0.0) for use by Ceph only.
+arrow-cpp.overrideAttrs (finalAttrs: {
+  version = "23.0.0";
+  src = fetchFromGitHub {
+    owner = "apache";
+    repo = "arrow";
+    rev = "apache-arrow-${finalAttrs.version}";
+    hash = "sha256-BluUlbtGJwvlrpN/c/KziOfFh5dvzZyuCy4JZkkFea4=";
+  };
+})
diff --git a/pkgs/by-name/ce/ceph/ceph.nix b/pkgs/by-name/ce/ceph/ceph.nix
index 8fee8f501db9..e4928fe5cefb 100644
--- a/pkgs/by-name/ce/ceph/ceph.nix
+++ b/pkgs/by-name/ce/ceph/ceph.nix
@@ -23,7 +23,7 @@
 
   # Runtime dependencies
 
-  arrow-cpp,
+  ceph-arrow-cpp,
   babeltrace,
   ceph-boost,
   bzip2,
@@ -173,7 +173,7 @@ stdenv.mkDerivation {
   buildInputs =
     cryptoLibsMap.${cryptoStr}
     ++ [
-      arrow-cpp
+      ceph-arrow-cpp
       babeltrace
       ceph-boost
       bzip2
@@ -389,7 +389,7 @@ stdenv.mkDerivation {
   passthru = {
     inherit (ceph-src) version;
     inherit overrideScope;
-    inherit arrow-cpp;
+    arrow-cpp = ceph-arrow-cpp; # remove once we remove version vendoring for this
     pythonEnv = ceph-python-env;
     tests = {
       inherit (nixosTests)
diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
index 6efdb5319cdf..ce87d10fedba 100644
--- a/pkgs/by-name/ce/ceph/scope.nix
+++ b/pkgs/by-name/ce/ceph/scope.nix
@@ -4,6 +4,12 @@
 lib.makeScope pkgs.newScope (self: {
   ceph-rocksdb = self.callPackage ./rocksdb.nix { };
 
+  # Ceph's `s3select` code needs `arrow/util/span.h`, which `arrow-cpp` removed
+  # in 24.0.0. We vendor the last `arrow-cpp` version that still ships it.
+  # See: https://github.com/NixOS/nixpkgs/issues/542206
+  # Should be removed when Ceph supports arrow-cpp >= 24.
+  ceph-arrow-cpp = self.callPackage ./arrow-cpp.nix { };
+
   # to get an idea which Python versions are supported by Ceph, see upstream `do_cmake.sh` (see `PYBUILD=` variable)
   ceph-python = self.callPackage ({ python312 }: python312) { };
   ceph-python-common = self.callPackage ./python-common.nix { };
