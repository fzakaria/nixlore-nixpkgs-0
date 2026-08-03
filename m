From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siesta: 5.4.1 -> 5.4.2
Date: Mon, 03 Aug 2026 13:58:37 +0000
Message-ID: <548830.patch.4ab58f87b7ac@nixpkgs.nixlore.dev>
In-Reply-To: <548830@nixpkgs.nixlore.dev>
References: <548830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548830/commits/4ab58f87b7aca2110a1d65de0e3751ce9a2efd0d
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/siesta/package.nix | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/siesta/package.nix b/pkgs/by-name/si/siesta/package.nix
index 7c6dd18d31c0..2eca0f97e1f5 100644
--- a/pkgs/by-name/si/siesta/package.nix
+++ b/pkgs/by-name/si/siesta/package.nix
@@ -8,6 +8,7 @@
   useMpi ? false,
   mpi,
   fetchFromGitLab,
+  fetchpatch,
   cmake,
   pkg-config,
   readline,
@@ -18,16 +19,25 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "siesta";
-  version = "5.4.1";
+  version = "5.4.2";
 
   src = fetchFromGitLab {
     owner = "siesta-project";
     repo = "siesta";
     tag = finalAttrs.version;
-    hash = "sha256-pud8RlJAT+0TwyPRsbf5D/8FfLjZvPYPf84Xb7UH6os=";
+    hash = "sha256-J6cR8h6wMaofNLcTVyH9cr59FN533GhkviOQ4/5whIM=";
     fetchSubmodules = true;
   };
 
+  patches = [
+    # upstream patch, remove with next upgrade
+    (fetchpatch {
+      name = "gcc-bug-125383";
+      url = "https://gitlab.com/siesta-project/siesta/-/commit/bb6d7f5493c19078ecc236cf36b8672eeaf228c8.patch";
+      hash = "sha256-p7jE5m055m0XW/lJHtyHYmGIJ3Dz+5sLy0jcG/zyAqg=";
+    })
+  ];
+
   passthru = {
     inherit mpi;
     updateScript = nix-update-script { };
@@ -59,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-DCMAKE_INSTALL_LIBDIR=lib"
   ];
 
-  enableParallelBuilding = false; # Started making trouble with gcc-11
+  enableParallelBuilding = true;
 
   preBuild =
     if useMpi then
