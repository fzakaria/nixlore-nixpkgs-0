From: "blinry" <mail@blinry.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tic-80: 1.1-unstable-2025-12-30 -> 1.2.0
Date: Fri, 18 Sep 2026 09:57:04 +0000
Message-ID: <564534.patch.6a3ad5f9e965@nixpkgs.nixlore.dev>
In-Reply-To: <564534@nixpkgs.nixlore.dev>
References: <564534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564534/commits/6a3ad5f9e9651e30ff32d3270b9d4a98617ca4ef
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping the "revision" variable, as the displayed version should now be
"1.2.0".

In addition, giflib and libpng are two libraries we can provide via
nixpkgs instead of the vendored submodules.
---
 pkgs/by-name/ti/tic-80/package.nix | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
index 76d7382ec097..0a90d7f497f5 100644
--- a/pkgs/by-name/ti/tic-80/package.nix
+++ b/pkgs/by-name/ti/tic-80/package.nix
@@ -11,6 +11,8 @@
   libGL,
   libGLU,
   libx11,
+  giflib,
+  libpng,
   janet,
   lua5_3_compat,
   quickjs,
@@ -20,37 +22,29 @@
   withPro ? false,
 }:
 let
-  # git rev-list HEAD --count
-  revision = "3049";
-  year = "2025";
+  year = "2026";
 in
 
 stdenv.mkDerivation {
   pname = "tic-80";
-  # use an untagged version until upstream tags a new version. We want
-  # 'PREFER_SYSTEM_LIBRARIES', and without it tic-80 won't build
-  version = "1.1-unstable-2025-12-30";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "nesbox";
     repo = "TIC-80";
-    rev = "881828910e77c799c1a6894cadc2d05a5c2f3f70";
+    rev = "v1.2.0";
     # TIC-80 vendors its dependencies as submodules. For the following dependencies,
     # there are no (or no compatible) packages in nixpkgs yet, so we use the vendored
     # ones as a fill-in: wasm, squirrel, pocketpy, argparse, naett,
     # sdlgpu, mruby.
     fetchSubmodules = true;
-    hash = "sha256-bqLVoLJpT62k9d+WZUgIu4ClcJNUvURB7j+NE/fzWNk=";
+    hash = "sha256-RTtqgGAAolK1qoaKV08i/KfGu7fd34W+AyXeNcqPVgk=";
   };
 
-  # TIC-80 tries to determine the revision part of the version using its Git history.
-  # Because using leaveDotGit tends be non-reproducible with submodules, we just
-  # hardcode it.
   # To avoid the awkward copyright range of "2017-1980", which would be caused by the
   # sandbox environment, hardcode the year of the release.
   postPatch = ''
     substituteInPlace cmake/version.cmake \
-      --replace-fail 'set(VERSION_REVISION 0)' 'set(VERSION_REVISION ${revision})' \
       --replace-fail 'string(TIMESTAMP VERSION_YEAR "%Y")' 'set(VERSION_YEAR "${year}")'
   '';
 
@@ -95,6 +89,8 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libx11
+    giflib
+    libpng
     janet
     (lua5_3_compat.withPackages (ps: [ ps.fennel ]))
     quickjs
