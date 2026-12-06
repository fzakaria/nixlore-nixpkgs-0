From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cdrkit: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:15:48 +0000
Message-ID: <598344.patch.951f3e15d60c@nixpkgs.nixlore.dev>
In-Reply-To: <598344@nixpkgs.nixlore.dev>
References: <598344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598344/commits/951f3e15d60c2a3da539ee002a981e3992a00dde
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cdrkit/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/cd/cdrkit/package.nix b/pkgs/by-name/cd/cdrkit/package.nix
index 7a98a58240ae..c1908258d467 100644
--- a/pkgs/by-name/cd/cdrkit/package.nix
+++ b/pkgs/by-name/cd/cdrkit/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  bashNonInteractive,
   cmake,
   libcap,
   zlib,
@@ -26,11 +27,15 @@ stdenv.mkDerivation (finalAttrs: {
     ./cmake-4.patch
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
     quilt
   ];
   buildInputs = [
+    bashNonInteractive # Shebangs of cdda2ogg, pitchplay and readmult
     zlib
     bzip2
     perl
