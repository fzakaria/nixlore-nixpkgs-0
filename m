From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git2cl: modernize & unstable-2008-08-27 -> 3.0
Date: Wed, 17 Dec 2025 09:15:44 +0000
Message-ID: <471600.patch.9313f5c5fe25@nixpkgs.nixlore.dev>
In-Reply-To: <471600@nixpkgs.nixlore.dev>
References: <471600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471600/commits/9313f5c5fe259ed722008ec54abad18733ba423d
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git2cl/package.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/git2cl/package.nix b/pkgs/by-name/gi/git2cl/package.nix
index 35ad49505986..4dd5912ec30a 100644
--- a/pkgs/by-name/gi/git2cl/package.nix
+++ b/pkgs/by-name/gi/git2cl/package.nix
@@ -1,24 +1,25 @@
 {
-  fetchgit,
+  fetchFromGitLab,
   lib,
-  stdenv,
   perl,
+  stdenv,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "git2cl";
-  version = "unstable-2008-08-27";
+  version = "3.0";
 
-  src = fetchgit {
-    url = "git://repo.or.cz/git2cl.git";
-    rev = "8373c9f74993e218a08819cbcdbab3f3564bbeba";
-    sha256 = "b0d39379640c8a12821442431e2121f7908ce1cc88ec8ec6bede218ea8c21f2f";
+  src = fetchFromGitLab {
+    owner = "jas";
+    repo = "git2cl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KEEUKSP7+05VIb/EhuCy0t1qP/UU0iqNzU4AacbdpTg=";
   };
 
   buildInputs = [ perl ];
   installPhase = ''
     install -D -m755 git2cl $out/bin/git2cl
-    install -D -m644 README $out/share/doc/git2cl/README
+    install -D -m644 README.md $out/share/doc/git2cl/README.md
   '';
 
   meta = {
@@ -27,4 +28,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.unix;
     mainProgram = "git2cl";
   };
-}
+})
