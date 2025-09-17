From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] glog: move to glog_0_7
Date: Wed, 17 Sep 2025 16:03:40 +0000
Message-ID: <443790.patch.ccce12659858@nixpkgs.nixlore.dev>
In-Reply-To: <443790@nixpkgs.nixlore.dev>
References: <443790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443790/commits/ccce126598589c9eaa6c57932c6f830b5aca9d20
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buildbox/package.nix |  4 +-
 pkgs/by-name/fo/folly/package.nix    |  4 +-
 pkgs/by-name/gl/glog/package.nix     | 99 ----------------------------
 pkgs/by-name/gl/glog_0_7/package.nix | 99 ++++++++++++++++++++++++++++
 pkgs/by-name/li/librime/package.nix  |  4 +-
 pkgs/top-level/all-packages.nix      |  2 +
 6 files changed, 107 insertions(+), 105 deletions(-)
 delete mode 100644 pkgs/by-name/gl/glog/package.nix
 create mode 100644 pkgs/by-name/gl/glog_0_7/package.nix

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index e848f28b9170..aa62dc5f3315 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -11,7 +11,7 @@
   gbenchmark,
   gtest,
   protobuf,
-  glog,
+  glog_0_7,
   nlohmann_json,
   zlib,
   openssl,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     bubblewrap
     fuse3
     gbenchmark
-    glog
+    glog_0_7
     grpc
     gtest
     libuuid
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index d9ba29def720..54eb2beb2d93 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -12,7 +12,7 @@
   double-conversion,
   fast-float,
   gflags,
-  glog,
+  glog_0_7,
   libevent,
   zlib,
   openssl,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     double-conversion
     fast-float
     gflags
-    glog
+    glog_0_7
     libevent
     zlib
     openssl
diff --git a/pkgs/by-name/gl/glog/package.nix b/pkgs/by-name/gl/glog/package.nix
deleted file mode 100644
index af0e1c877259..000000000000
--- a/pkgs/by-name/gl/glog/package.nix
+++ /dev/null
@@ -1,99 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  cmake,
-  gflags,
-  gtest,
-  perl,
-  pkgsBuildHost,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "glog";
-  version = "0.7.1";
-
-  src = fetchFromGitHub {
-    owner = "google";
-    repo = "glog";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
-  };
-
-  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    substituteInPlace src/logging_unittest.cc \
-      --replace-warn "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
-  '';
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ gtest ];
-
-  propagatedBuildInputs = [ gflags ];
-
-  cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=ON"
-    # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
-    # stdenv.cc is clang. But the module doesn't get installed, causing
-    # consumers of the CMake config file to fail at the configuration step.
-    # Explicitly disabling unwind support sidesteps the issue.
-    "-DWITH_UNWIND=OFF"
-  ];
-
-  doCheck = true;
-
-  # There are some non-thread safe tests that can fail
-  enableParallelChecking = false;
-  nativeCheckInputs = [ perl ];
-
-  env.GTEST_FILTER =
-    let
-      filteredTests =
-        lib.optionals stdenv.hostPlatform.isMusl [
-          "Symbolize.SymbolizeStackConsumption"
-          "Symbolize.SymbolizeWithDemanglingStackConsumption"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isStatic [
-          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
-        ]
-        ++ lib.optionals stdenv.cc.isClang [
-          # Clang optimizes an expected allocation away.
-          # See https://github.com/google/glog/issues/937
-          "DeathNoAllocNewHook.logging"
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
-        ];
-    in
-    "-${builtins.concatStringsSep ":" filteredTests}";
-
-  checkPhase =
-    let
-      excludedTests =
-        lib.optionals stdenv.hostPlatform.isDarwin [
-          "mock-log"
-        ]
-        ++ [
-          "logging" # works around segfaults for now
-        ];
-      excludedTestsRegex = lib.optionalString (
-        excludedTests != [ ]
-      ) "(${lib.concatStringsSep "|" excludedTests})";
-    in
-    ''
-      runHook preCheck
-      ctest -E "${excludedTestsRegex}" --output-on-failure
-      runHook postCheck
-    '';
-
-  meta = with lib; {
-    homepage = "https://github.com/google/glog";
-    license = licenses.bsd3;
-    description = "Library for application-level logging";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [
-      nh2
-      r-burns
-    ];
-  };
-})
diff --git a/pkgs/by-name/gl/glog_0_7/package.nix b/pkgs/by-name/gl/glog_0_7/package.nix
new file mode 100644
index 000000000000..af0e1c877259
--- /dev/null
+++ b/pkgs/by-name/gl/glog_0_7/package.nix
@@ -0,0 +1,99 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  cmake,
+  gflags,
+  gtest,
+  perl,
+  pkgsBuildHost,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "glog";
+  version = "0.7.1";
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "glog";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-+nwWP6VBmhgU7GCPSEGUzvUSCc48wXME181WpJ5ABP4=";
+  };
+
+  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
+    substituteInPlace src/logging_unittest.cc \
+      --replace-warn "/usr/bin/true" "${pkgsBuildHost.coreutils}/bin/true"
+  '';
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ gtest ];
+
+  propagatedBuildInputs = [ gflags ];
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS=ON"
+    # glog's custom FindUnwind.cmake module detects LLVM's unwind in case
+    # stdenv.cc is clang. But the module doesn't get installed, causing
+    # consumers of the CMake config file to fail at the configuration step.
+    # Explicitly disabling unwind support sidesteps the issue.
+    "-DWITH_UNWIND=OFF"
+  ];
+
+  doCheck = true;
+
+  # There are some non-thread safe tests that can fail
+  enableParallelChecking = false;
+  nativeCheckInputs = [ perl ];
+
+  env.GTEST_FILTER =
+    let
+      filteredTests =
+        lib.optionals stdenv.hostPlatform.isMusl [
+          "Symbolize.SymbolizeStackConsumption"
+          "Symbolize.SymbolizeWithDemanglingStackConsumption"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isStatic [
+          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
+        ]
+        ++ lib.optionals stdenv.cc.isClang [
+          # Clang optimizes an expected allocation away.
+          # See https://github.com/google/glog/issues/937
+          "DeathNoAllocNewHook.logging"
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          "LogBacktraceAt.DoesBacktraceAtRightLineWhenEnabled"
+        ];
+    in
+    "-${builtins.concatStringsSep ":" filteredTests}";
+
+  checkPhase =
+    let
+      excludedTests =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "mock-log"
+        ]
+        ++ [
+          "logging" # works around segfaults for now
+        ];
+      excludedTestsRegex = lib.optionalString (
+        excludedTests != [ ]
+      ) "(${lib.concatStringsSep "|" excludedTests})";
+    in
+    ''
+      runHook preCheck
+      ctest -E "${excludedTestsRegex}" --output-on-failure
+      runHook postCheck
+    '';
+
+  meta = with lib; {
+    homepage = "https://github.com/google/glog";
+    license = licenses.bsd3;
+    description = "Library for application-level logging";
+    platforms = platforms.unix;
+    maintainers = with maintainers; [
+      nh2
+      r-burns
+    ];
+  };
+})
diff --git a/pkgs/by-name/li/librime/package.nix b/pkgs/by-name/li/librime/package.nix
index 0fe02f722c0f..35a65de865de 100644
--- a/pkgs/by-name/li/librime/package.nix
+++ b/pkgs/by-name/li/librime/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   boost,
-  glog,
+  glog_0_7,
   leveldb,
   marisa,
   opencc,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     boost
-    glog
+    glog_0_7
     leveldb
     marisa
     opencc
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bfcb9420c884..148309516c7e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6303,6 +6303,8 @@ with pkgs;
 
   anybadge = with python3Packages; toPythonApplication anybadge;
 
+  glog = ng-log;
+
   ansible = ansible_2_19;
   ansible_2_19 = python3Packages.toPythonApplication python3Packages.ansible-core;
   ansible_2_18 = python3Packages.toPythonApplication (
