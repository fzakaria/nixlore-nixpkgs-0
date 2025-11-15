From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl: remove sw_vers darwin patch
Date: Sat, 15 Nov 2025 23:29:21 +0000
Message-ID: <462080.patch.d35ac1297cb9@nixpkgs.nixlore.dev>
In-Reply-To: <462080@nixpkgs.nixlore.dev>
References: <462080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462080/commits/d35ac1297cb975857593a739d717ec901410c62f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch fails to apply on 5.42.

It's no longer needed since:
https://github.com/Perl/perl5/commit/55b5890c26936402c07d7ae9e41b2b9842e36842
---
 pkgs/development/interpreters/perl/interpreter.nix |  5 +----
 pkgs/development/interpreters/perl/sw_vers.patch   | 13 -------------
 2 files changed, 1 insertion(+), 17 deletions(-)
 delete mode 100644 pkgs/development/interpreters/perl/sw_vers.patch

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 70368487e61b..8c78a5324736 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -37,10 +37,7 @@ let
     ./no-sys-dirs.patch
   ]
   ++ lib.optional stdenv.hostPlatform.isSunOS ./ld-shared.patch
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    ./cpp-precomp.patch
-    ./sw_vers.patch
-  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin ./cpp-precomp.patch
   ++ lib.optional crossCompiling ./cross.patch;
 
   libc = if stdenv.cc.libc or null != null then stdenv.cc.libc else "/usr";
diff --git a/pkgs/development/interpreters/perl/sw_vers.patch b/pkgs/development/interpreters/perl/sw_vers.patch
deleted file mode 100644
index 2e30dba92924..000000000000
--- a/pkgs/development/interpreters/perl/sw_vers.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/hints/darwin.sh b/hints/darwin.sh
-index afadf53..80b7533 100644
---- a/hints/darwin.sh
-+++ b/hints/darwin.sh
-@@ -329,7 +329,7 @@ EOM
-     # sw_vers output                 what we want
-     # "ProductVersion:    10.10.5"   "10.10"
-     # "ProductVersion:    10.11"     "10.11"
--        prodvers=`sw_vers|awk '/^ProductVersion:/{print $2}'|awk -F. '{print $1"."$2}'`
-+        prodvers="${MACOSX_DEPLOYMENT_TARGET:-10.12}"
-     case "$prodvers" in
-     10.*)
-       add_macosx_version_min ccflags $prodvers
