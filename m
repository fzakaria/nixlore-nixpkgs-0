From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libphonenumber: 9.0.43 -> 9.0.45
Date: Sun, 06 Dec 2026 00:30:41 +0000
Message-ID: <598142.patch.394e9d3636bc@nixpkgs.nixlore.dev>
In-Reply-To: <598142@nixpkgs.nixlore.dev>
References: <598142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598142/commits/394e9d3636bc84a9d94ced1ed41cb3b77f57523e
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../li/libphonenumber/boost-1.89.patch        | 22 -------------------
 pkgs/by-name/li/libphonenumber/package.nix    |  9 ++------
 2 files changed, 2 insertions(+), 29 deletions(-)
 delete mode 100644 pkgs/by-name/li/libphonenumber/boost-1.89.patch

diff --git a/pkgs/by-name/li/libphonenumber/boost-1.89.patch b/pkgs/by-name/li/libphonenumber/boost-1.89.patch
deleted file mode 100644
index 835721381768..000000000000
--- a/pkgs/by-name/li/libphonenumber/boost-1.89.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-From 72c1023fbf00fc48866acab05f6ccebcae7f3213 Mon Sep 17 00:00:00 2001
-From: Michael Cho <michael@michaelcho.dev>
-Date: Mon, 11 Aug 2025 17:08:15 -0400
-Subject: [PATCH] Fix build with Boost 1.89.0
-
----
- cpp/CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/cpp/CMakeLists.txt b/cpp/CMakeLists.txt
-index 27e4680ccc..39f05d2c9a 100644
---- a/cpp/CMakeLists.txt
-+++ b/cpp/CMakeLists.txt
-@@ -145,7 +145,7 @@ if (USE_BOOST)
-   if (WIN32)
-     set (Boost_USE_STATIC_LIBS ON)
-   endif ()
--  find_package (Boost 1.40.0 COMPONENTS date_time system thread)
-+  find_package (Boost 1.40.0 COMPONENTS date_time thread OPTIONAL_COMPONENTS system)
-   if (NOT Boost_FOUND)
-     print_error ("Boost Date_Time/System/Thread" "Boost")
-   endif ()
diff --git a/pkgs/by-name/li/libphonenumber/package.nix b/pkgs/by-name/li/libphonenumber/package.nix
index 1bbbd2101569..04ed2a4b2d1e 100644
--- a/pkgs/by-name/li/libphonenumber/package.nix
+++ b/pkgs/by-name/li/libphonenumber/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libphonenumber";
-  version = "9.0.43";
+  version = "9.0.45";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "libphonenumber";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+pxQPfncVuMfVCgp/TWPx4A3Lh7EtW1sQll+8CIW6OE=";
+    hash = "sha256-9jLhLTUMJPVHPh4vM8WmRfq6O7Yi2ENVKW+q4C9/prE=";
   };
 
   patches = [
@@ -30,11 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     ./build-reproducibility.patch
     # Fix include directory in generated cmake files with split outputs
     ./cmake-include-dir.patch
-    # Finding `boost_system` fails because the stub compiled library of
-    # Boost.System, which has been a header-only library since 1.69, was
-    # removed in 1.89.
-    # Upstream PR: https://github.com/google/libphonenumber/pull/3903
-    ./boost-1.89.patch
   ];
 
   outputs = [
