From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proj: Fix compatibility issue with mapnik
Date: Sat, 26 Sep 2026 16:28:50 +0000
Message-ID: <567204.patch.a7c694d3d807@nixpkgs.nixlore.dev>
In-Reply-To: <567204@nixpkgs.nixlore.dev>
References: <567204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567204/commits/a7c694d3d807468e71866166d1e09f3db4500c6a
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this change, mapnik fails to compile with the following strange error message:
```
CMake Error in CMakeLists.txt:
  No known features for C compiler

  ""

  version .
```
---
 pkgs/by-name/pr/proj/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/pr/proj/package.nix b/pkgs/by-name/pr/proj/package.nix
index 90edb8a6665a..326f2c579c16 100644
--- a/pkgs/by-name/pr/proj/package.nix
+++ b/pkgs/by-name/pr/proj/package.nix
@@ -14,6 +14,7 @@
   python3,
   cacert,
   writableTmpDirAsHomeHook,
+  fetchpatch2,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -32,6 +33,14 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://github.com/OSGeo/PROJ/pull/3252
     ./only-add-curl-for-static-builds.patch
+
+    # Unbreak mapnik
+    (fetchpatch2 {
+      name = "fix_issue_with_target_compile_features.patch";
+      # https://github.com/OSGeo/PROJ/pull/4863
+      url = "https://github.com/OSGeo/PROJ/commit/7ea0fd3ba479845464b34ccf5265b8e6d055cde5.patch?full_index=1";
+      hash = "sha256-IIe0T1/8Jv7tvhUupFn46PaFi7zggAT79EC55cmxHSs=";
+    })
   ];
 
   outputs = [
