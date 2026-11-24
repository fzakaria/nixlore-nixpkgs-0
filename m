From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lapack-reference: fix version
Date: Tue, 24 Nov 2026 14:32:02 +0000
Message-ID: <592591.patch.8b95e7935e78@nixpkgs.nixlore.dev>
In-Reply-To: <592591@nixpkgs.nixlore.dev>
References: <592591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592591/commits/8b95e7935e78f030041ed0ed8788e228de93a6a9
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lapack-reference/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/la/lapack-reference/package.nix b/pkgs/by-name/la/lapack-reference/package.nix
index 393f0549be65..e8a7fb0aca39 100644
--- a/pkgs/by-name/la/lapack-reference/package.nix
+++ b/pkgs/by-name/la/lapack-reference/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   gfortran,
   cmake,
   shared ? true,
@@ -21,6 +22,17 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-SfKsvZ07v87tFFd9bnkIEdervyX/ucLfs/TOsl08aKQ=";
   };
 
+  patches = [
+    # Version was not updated in time for 3.12.1 release
+    # https://github.com/Reference-LAPACK/lapack/issues/1103
+    # https://github.com/Reference-LAPACK/lapack/pull/1095
+    (fetchpatch2 {
+      name = "fix-liblapack-version.patch";
+      url = "https://github.com/Reference-LAPACK/lapack/commit/3e242fc8d5d38f0425c6018fe88abf31e1a9e80f.patch?full_index=1";
+      hash = "sha256-U0jI8oMV7ua17XcmiSxchKN0kwKH04VkoS3kYc55Vno=";
+    })
+  ];
+
   nativeBuildInputs = [
     gfortran
     cmake
