From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/25] svnfs: move NIX_LDFLAGS into env for structuredAttrs
Date: Sun, 01 Feb 2026 22:31:46 +0000
Message-ID: <486066.patch.38791474f57a@nixpkgs.nixlore.dev>
In-Reply-To: <486066@nixpkgs.nixlore.dev>
References: <486066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486066/commits/38791474f57a8968637d27e70f1016723bf8436d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svnfs/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sv/svnfs/package.nix b/pkgs/by-name/sv/svnfs/package.nix
index 2c07913c63d2..d955b25b5a41 100644
--- a/pkgs/by-name/sv/svnfs/package.nix
+++ b/pkgs/by-name/sv/svnfs/package.nix
@@ -41,12 +41,20 @@ stdenv.mkDerivation (finalAttrs: {
     export LD_LIBRARY_PATH=${subversion.out}/lib
   '';
 
-  # -fcommon: workaround build failure on -fno-common toolchains like upstream
-  # gcc-10. Otherwise build fails as:
-  #   ld: svnclient.o:/build/svnfs-0.4/src/svnfs.h:40: multiple definition of
-  #     `dirbuf'; svnfs.o:/build/svnfs-0.4/src/svnfs.h:40: first defined here
-  env.NIX_CFLAGS_COMPILE = "-I ${subversion.dev}/include/subversion-1 -fcommon";
-  NIX_LDFLAGS = "-lsvn_client-1 -lsvn_subr-1";
+  env = {
+    # -fcommon: workaround build failure on -fno-common toolchains like upstream
+    # gcc-10. Otherwise build fails as:
+    #   ld: svnclient.o:/build/svnfs-0.4/src/svnfs.h:40: multiple definition of
+    #     `dirbuf'; svnfs.o:/build/svnfs-0.4/src/svnfs.h:40: first defined here
+    NIX_CFLAGS_COMPILE = toString [
+      "-I ${subversion.dev}/include/subversion-1"
+      "-fcommon"
+    ];
+    NIX_LDFLAGS = toString [
+      "-lsvn_client-1"
+      "-lsvn_subr-1"
+    ];
+  };
 
   meta = {
     description = "FUSE filesystem for accessing Subversion repositories";
