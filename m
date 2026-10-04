From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix_2_94: drop
Date: Sun, 04 Oct 2026 20:00:48 +0000
Message-ID: <570260.patch.75cfce99955b@nixpkgs.nixlore.dev>
In-Reply-To: <570260@nixpkgs.nixlore.dev>
References: <570260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570260/commits/75cfce99955b3954ec93e40d164370b3048ae1d9
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

26.11 is around the corner and the Lix team will support 2.95/2.96 in
the 26.11 cycle.

To prepare for this, we perform this drop.

If you have bugs that are solved only by 2.94, open an issue and we will
prioritize and backport it in 2.95!

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/tools/package-management/lix/2.94.nix    | 21 --------------
 pkgs/tools/package-management/lix/default.nix | 28 +------------------
 2 files changed, 1 insertion(+), 48 deletions(-)
 delete mode 100644 pkgs/tools/package-management/lix/2.94.nix

diff --git a/pkgs/tools/package-management/lix/2.94.nix b/pkgs/tools/package-management/lix/2.94.nix
deleted file mode 100644
index 978712923cca..000000000000
--- a/pkgs/tools/package-management/lix/2.94.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  fetchFromGitea,
-  rustPlatform,
-}:
-rec {
-  version = "2.94.2";
-
-  src = fetchFromGitea {
-    domain = "git.lix.systems";
-    owner = "lix-project";
-    repo = "lix";
-    rev = version;
-    hash = "sha256-Nmqsl/YCnBW5U3TUfFWHGVUbyS2/Ll655BAE3qZilC4=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    name = "lix-${version}";
-    inherit src;
-    hash = "sha256-APm8m6SVEAO17BBCka13u85/87Bj+LePP7Y3zHA3Mpg=";
-  };
-}
diff --git a/pkgs/tools/package-management/lix/default.nix b/pkgs/tools/package-management/lix/default.nix
index 406dea562e32..94dcc04c8a68 100644
--- a/pkgs/tools/package-management/lix/default.nix
+++ b/pkgs/tools/package-management/lix/default.nix
@@ -7,10 +7,7 @@
   aws-sdk-cpp,
   boehmgc,
   callPackage,
-  fetchgit,
-  fetchFromGitHub,
   fetchFromGitea,
-  fetchpatch2,
   fetchpatch,
   rustPlatform,
   editline,
@@ -37,25 +34,12 @@
   confDir ? "/etc",
 }:
 let
-  lixMdbookPatch = fetchpatch2 {
-    name = "lix-mdbook-0.5-support.patch";
-    url = "https://git.lix.systems/lix-project/lix/commit/54df89f601b3b4502a5c99173c9563495265d7e7.patch";
-    excludes = [ "package.nix" ];
-    hash = "sha256-uu/SIG8fgVVWhsGxmszTPHwe4SQtLgbxdShOMKbeg2w=";
-  };
-
   lixFunctional2TimeoutPatch = fetchpatch {
     name = "lix-f2-increase-timeouts-and-max-worker-count.patch";
     url = "https://git.lix.systems/lix-project/lix/commit/c6d22874d6dffc9646279601ad546c1d78d9a409.patch";
     hash = "sha256-V6Q9XFsdla/OPwGPvAkb8mBisdfQbkaNKqpCfL3Tk4U=";
   };
 
-  lixSyscallhPatch = fetchpatch {
-    name = "lix-libutil-always-include-sys-syscallh.patch";
-    url = "https://git.lix.systems/lix-project/lix/commit/570f5b8d1f7ad4e3146dd307a223e8a6993ddcc5.patch";
-    hash = "sha256-7fs1D50XhUIQj09VNPsWRLobSwWpr3s7u4qexQFK1lw=";
-  };
-
   makeLixScope =
     {
       attrName,
@@ -194,17 +178,6 @@ lib.makeExtensible (
   {
     inherit makeLixScope;
 
-    lix_2_94 = self.makeLixScope {
-      attrName = "lix_2_94";
-
-      lix-args = (import ./2.94.nix { inherit fetchFromGitea rustPlatform; }) // {
-        patches = [
-          lixMdbookPatch
-          lixSyscallhPatch
-        ];
-      };
-    };
-
     lix_2_95 = self.makeLixScope {
       attrName = "lix_2_95";
 
@@ -253,5 +226,6 @@ lib.makeExtensible (
     lix_2_91 = throw (removedMessage "2.91"); # added in 2025-09-11
     lix_2_92 = throw (removedMessage "2.92"); # added in 2025-09-11
     lix_2_93 = throw (removedMessage "2.93"); # added in 2026-04-19
+    lix_2_94 = throw (removedMessage "2.94"); # added in 2026-10-04
   }
 )
