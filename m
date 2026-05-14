From: "Anthony Wang" <a@unnamed.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cgit: 1.3 -> 1.3.1
Date: Thu, 14 May 2026 23:58:00 +0000
Message-ID: <520268.patch.5519e3979f2a@nixpkgs.nixlore.dev>
In-Reply-To: <520268@nixpkgs.nixlore.dev>
References: <520268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520268/commits/5519e3979f2ac964ae02ab4aeb11779faa451685
X-GitHub-Login: i-love-lean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://lists.zx2c4.com/pipermail/cgit/2026-May/004993.html
---
 pkgs/by-name/cg/cgit/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/cg/cgit/package.nix b/pkgs/by-name/cg/cgit/package.nix
index f2c1c3a12266..e56eace373ec 100644
--- a/pkgs/by-name/cg/cgit/package.nix
+++ b/pkgs/by-name/cg/cgit/package.nix
@@ -23,21 +23,21 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cgit";
-  version = "1.3";
+  version = "1.3.1";
 
   src = fetchurl {
-    url = "https://git.zx2c4.com/cgit/snapshot/cgit-1.3.tar.xz";
-    sha256 = "836b6edbc7f99e11037a8b928d609ce346ed77a55545e17fff8cea59b5b7aa42";
+    url = "https://git.zx2c4.com/cgit/snapshot/cgit-${finalAttrs.version}.tar.xz";
+    sha256 = "c40fd71e120783d5e57d822208f3e17333cde2cd4baf3e7c8c75630b68afe12a";
   };
 
   # cgit is tightly coupled with git and needs a git source tree to build.
   # IMPORTANT: Remember to check which git version cgit needs on every version
   # bump (look for "GIT_VER" in the top-level Makefile).
   gitSrc = fetchurl {
-    url = "mirror://kernel/software/scm/git/git-2.53.0.tar.xz";
-    hash = "sha256-WBi9fYCwYbu9/sikM9YJ3IgYoFmR9zH/xKVh4soYxlM=";
+    url = "mirror://kernel/software/scm/git/git-2.54.0.tar.xz";
+    hash = "sha256-9okWI2TBDeee+Jqo2/SHMesFfjTtu9IKylEM4BVGgaM=";
   };
 
   separateDebugInfo = true;
@@ -125,4 +125,4 @@ stdenv.mkDerivation {
       sternenseemann
     ];
   };
-}
+})
