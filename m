From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] net-cpp: Fix build with Boost 1.89
Date: Mon, 23 Feb 2026 21:51:45 +0000
Message-ID: <493457.patch.cc8c910e542e@nixpkgs.nixlore.dev>
In-Reply-To: <493457@nixpkgs.nixlore.dev>
References: <493457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493457/commits/cc8c910e542e5c2b4d203eec1606fa6496bf1518
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/net-cpp/package.nix | 31 +++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ne/net-cpp/package.nix b/pkgs/by-name/ne/net-cpp/package.nix
index 49a7d8db8614..961af44c5a4f 100644
--- a/pkgs/by-name/ne/net-cpp/package.nix
+++ b/pkgs/by-name/ne/net-cpp/package.nix
@@ -2,11 +2,11 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
   gitUpdater,
   makeFontsConf,
   testers,
-  # https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/issues/5
-  boost186,
+  boost,
   cmake,
   curl,
   doxygen,
@@ -46,11 +46,26 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
-  postPatch = lib.optionalString finalAttrs.finalPackage.doCheck ''
-    # Use wrapped python. Removing just the /usr/bin doesn't seem to work?
-    substituteInPlace tests/httpbin.h.in \
-      --replace '/usr/bin/python3' '${lib.getExe pythonEnv}'
-  '';
+  patches = [
+    # Remove when version > 3.2.0
+    (fetchpatch {
+      name = "0001-net-cpp-fix-compatibility-with-Boost-1.88.patch";
+      url = "https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/commit/9ff8651b11eb9dc0f64147001e10a57d1546a626.patch";
+      hash = "sha256-IEa3nhnv0oa5WmhIDG3OMrZmmoAZFeedAzKXAKVTIQg=";
+    })
+  ];
+
+  postPatch =
+    # https://gitlab.com/ubports/development/core/lib-cpp/net-cpp/-/merge_requests/22, too basic to bother with fetchpatch
+    ''
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'find_package(Boost COMPONENTS system' 'find_package(Boost COMPONENTS'
+    ''
+    + lib.optionalString finalAttrs.finalPackage.doCheck ''
+      # Use wrapped python. Removing just the /usr/bin doesn't seem to work?
+      substituteInPlace tests/httpbin.h.in \
+        --replace '/usr/bin/python3' '${lib.getExe pythonEnv}'
+    '';
 
   strictDeps = true;
 
@@ -63,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    boost186
+    boost
     curl
   ];
 
