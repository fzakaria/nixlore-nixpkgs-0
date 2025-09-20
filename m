From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] bullet: fix for CMake v4
Date: Sat, 20 Sep 2025 14:48:06 +0000
Message-ID: <444660.patch.c1f44d4e9151@nixpkgs.nixlore.dev>
In-Reply-To: <444660@nixpkgs.nixlore.dev>
References: <444660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444660/commits/c1f44d4e91519f3aa49f3a628942748a92dd4142
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bullet/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/bu/bullet/package.nix b/pkgs/by-name/bu/bullet/package.nix
index 287716871294..ed90d083b421 100644
--- a/pkgs/by-name/bu/bullet/package.nix
+++ b/pkgs/by-name/bu/bullet/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   libGLU,
   libGL,
@@ -26,6 +27,14 @@ stdenv.mkDerivation rec {
     libglut
   ];
 
+  patches = [
+    # fix for CMake v4, merged upstream
+    (fetchpatch {
+      url = "https://github.com/bulletphysics/bullet3/commit/d1a4256b3a019117f2bb6cb8c63d6367aaf512e2.patch";
+      hash = "sha256-FklMKYw5dKUcR5kZOkqv+KVLcWL/7r/0SAdYolmrn5A=";
+    })
+  ];
+
   postPatch = ''
     substituteInPlace examples/ThirdPartyLibs/Gwen/CMakeLists.txt \
       --replace "-DGLEW_STATIC" "-DGLEW_STATIC -Wno-narrowing"
