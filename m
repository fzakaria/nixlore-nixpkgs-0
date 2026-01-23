From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wargus: 3.3.1 -> 3.3.2
Date: Fri, 23 Jan 2026 01:09:16 +0000
Message-ID: <482880.patch.960f1ab1e806@nixpkgs.nixlore.dev>
In-Reply-To: <482880@nixpkgs.nixlore.dev>
References: <482880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482880/commits/960f1ab1e80609ea6b2359aa7be060c0064426e4
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wargus/package.nix   | 12 ++++++++++--
 pkgs/by-name/wa/wargus/stratagus.nix | 10 +++++++---
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/wa/wargus/package.nix b/pkgs/by-name/wa/wargus/package.nix
index 1b7af59b63c0..3119d1b833d2 100644
--- a/pkgs/by-name/wa/wargus/package.nix
+++ b/pkgs/by-name/wa/wargus/package.nix
@@ -4,6 +4,7 @@
   callPackage,
   fetchFromGitHub,
   fetchurl,
+  fetchpatch,
   runCommand,
   unzip,
   bchunk,
@@ -55,9 +56,16 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "wargus";
     repo = "wargus";
-    rev = "v${version}";
-    sha256 = "sha256-yJeMFxCD0ikwVPQApf+IBuMQ6eOjn1fVKNmqh6r760c=";
+    tag = "v${version}";
+    sha256 = "sha256-rU2uMhk7Hx9hrLR/iH2tHkJ2z4cVmJB3ISlvY6dfQKU=";
   };
+  patches = [
+    (fetchpatch {
+      # "change to cmake_minimum_required(VERSION 3.5) to fix CI"
+      url = "https://github.com/Wargus/wargus/commit/e89e121edadaf3ab365263c68b5baec305a5c65f.patch";
+      sha256 = "sha256-9FgflNyqZUrBY1prOahicnjslMxxUrK2bLspfGeZ6Os=";
+    })
+  ];
 
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/wa/wargus/stratagus.nix b/pkgs/by-name/wa/wargus/stratagus.nix
index 2d30f69e808d..18d270adbc1c 100644
--- a/pkgs/by-name/wa/wargus/stratagus.nix
+++ b/pkgs/by-name/wa/wargus/stratagus.nix
@@ -18,14 +18,18 @@
 
 stdenv.mkDerivation rec {
   pname = "stratagus";
-  version = "3.3.1";
+  version = "3.3.2";
 
   src = fetchFromGitHub {
     owner = "wargus";
     repo = "stratagus";
-    rev = "v${version}";
-    sha256 = "sha256-q8AvIWr/bOzI0wV0D2emxIXYEKDYmFxbtwr2BS+xYfA=";
+    tag = "v${version}";
+    sha256 = "sha256-VzTBd+59tGDdgp1ykdqXuBpT2pVHTnR71bb9/EVyW5Q=";
   };
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 2.9)" "cmake_minimum_required(VERSION 3.25)"
+  '';
 
   nativeBuildInputs = [
     cmake
