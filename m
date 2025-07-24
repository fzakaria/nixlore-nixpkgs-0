From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] rocmPackages.miopen: note that the broken lfsconfig workaround is really bad
Date: Thu, 24 Jul 2025 02:19:44 +0000
Message-ID: <427944.patch.561e8e5541f8@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944/commits/561e8e5541f82c66daef3ed946ffe06864822a2f
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/miopen/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/rocm-modules/6/miopen/default.nix b/pkgs/development/rocm-modules/6/miopen/default.nix
index 18256140473e..80b60f69a8f1 100644
--- a/pkgs/development/rocm-modules/6/miopen/default.nix
+++ b/pkgs/development/rocm-modules/6/miopen/default.nix
@@ -74,10 +74,10 @@ let
     fetchSubmodules = true;
     # WORKAROUND: .lfsconfig is incorrectly set to exclude everything upstream
     leaveDotGit = true;
+    # FIXME: if someone can reduce the level of awful here that would be really nice
     postFetch = ''
       export HOME=$(mktemp -d)
       cd $out
-      set -x
       git remote add origin $url
       git fetch origin +refs/tags/rocm-${version}:refs/tags/rocm-${version}
       git clean -fdx
@@ -86,8 +86,8 @@ let
       rm .lfsconfig
       git lfs install
       git lfs track "*.kdb.bz2"
-      GIT_TRACE=1 git lfs fetch --include="src/kernels/**"
-      GIT_TRACE=1 git lfs pull --include="src/kernels/**"
+      git lfs fetch --include="src/kernels/**"
+      git lfs pull --include="src/kernels/**"
       git lfs checkout
 
       rm -rf .git
