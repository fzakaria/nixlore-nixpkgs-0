From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alttab: fix `gcc-15` build
Date: Tue, 20 Jan 2026 21:46:19 +0000
Message-ID: <482086.patch.1c3ca1bc5525@nixpkgs.nixlore.dev>
In-Reply-To: <482086@nixpkgs.nixlore.dev>
References: <482086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482086/commits/1c3ca1bc5525574af375ef1b2e50ae331d3418b5
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails on `master` as
https://hydra.nixos.org/build/317969520:

    alttab.c:536:25: error: too many arguments to function 'getOffendingModifiersMask'; expected 0, have 1
      536 |     g.ignored_modmask = getOffendingModifiersMask(dpy); // or 0 for g.debug
          |                         ^~~~~~~~~~~~~~~~~~~~~~~~~ ~~~
---
 pkgs/by-name/al/alttab/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 0695c17551de..dfd726ddfc70 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   coreutils,
   fetchFromGitHub,
+  fetchpatch,
   autoconf,
   automake,
   pkg-config,
@@ -28,6 +29,15 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-1+hk0OeSriXPyefv3wOgeiW781PL4VP5Luvt+RS5jmg=";
   };
 
+  patches = [
+    # Fix gcc-15 build failure: https://github.com/sagb/alttab/pull/178
+    (fetchpatch {
+      name = "gcc-15.patch";
+      url = "https://github.com/sagb/alttab/commit/665e3e369f74ab0075c22a46a3cb3a9f76bdd762.patch";
+      hash = "sha256-7l74kXs0bAyozBbgOEzDSY+4NE2pjdVfWda0XiPvCz4=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoconf
     automake
