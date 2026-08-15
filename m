From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gawkextlib: unstable-2022-10-20->0-unstable-2024-01-21
Date: Sat, 15 Aug 2026 23:45:40 +0000
Message-ID: <553154.patch.011b7d60e046@nixpkgs.nixlore.dev>
In-Reply-To: <553154@nixpkgs.nixlore.dev>
References: <553154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553154/commits/011b7d60e046913b5472636a2bd3461c97f17359
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/gawk/gawkextlib.nix | 28 +++++++---------------------
 pkgs/top-level/all-packages.nix     |  6 +++++-
 2 files changed, 12 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 7fc2b6177fc7..654aac098afa 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -42,12 +42,12 @@ let
     in
     stdenv.mkDerivation rec {
       pname = "gawkextlib-${name}";
-      version = "unstable-2022-10-20";
+      version = "0-unstable-2024-01-21";
 
       src = fetchgit {
         url = "git://git.code.sf.net/p/gawkextlib/code";
-        rev = "f6c75b4ac1e0cd8d70c2f6c7a8d58b4d94cfde97";
-        sha256 = "sha256-0p3CrQ3TBl7UcveZytK/9rkAzn69RRM2GwY2eCeqlkg=";
+        rev = "9f5761589277bc1270ff671aa3afcca5bbc45e57";
+        hash = "sha256-NxkgVkA9YHhHOb2weQ+veVk8/VD0YpaDPwK2cGkQRKQ=";
       };
 
       inherit patches;
@@ -118,9 +118,6 @@ let
     errno = buildExtension {
       inherit gawkextlib;
       name = "errno";
-      extraPostPatch = ''
-        substituteInPlace Makefile.am --replace-fail 'cpp -M' '${stdenv.cc.targetPrefix}cpp -M'
-      '';
     };
     gd = buildExtension {
       inherit gawkextlib;
@@ -149,15 +146,7 @@ let
     lmdb = buildExtension {
       inherit gawkextlib;
       name = "lmdb";
-      extraPostPatch = ''
-        substituteInPlace Makefile.am --replace-fail 'cpp -M' '${stdenv.cc.targetPrefix}cpp -M'
-      '';
       extraBuildInputs = [ lmdb ];
-      #  mdb_env_open(env, /dev/null)
-      #! No such device
-      #  mdb_env_open(env, /dev/null)
-      #! Operation not supported by device
-      doCheck = !stdenv.hostPlatform.isDarwin;
     };
     mbs = buildExtension {
       inherit gawkextlib;
@@ -183,6 +172,10 @@ let
       name = "pgsql";
       extraBuildInputs = [ libpq ];
     };
+    reclen = buildExtension {
+      inherit gawkextlib;
+      name = "reclen";
+    };
     redis = buildExtension {
       inherit gawkextlib;
       name = "redis";
@@ -191,13 +184,6 @@ let
     select = buildExtension {
       inherit gawkextlib;
       name = "select";
-      extraPostPatch = ''
-        substituteInPlace Makefile.am --replace-fail 'cpp -M' '${stdenv.cc.targetPrefix}cpp -M'
-      '';
-    };
-    timex = buildExtension {
-      inherit gawkextlib;
-      name = "timex";
     };
     xml = buildExtension {
       inherit gawkextlib;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee88cde4d479..13f283254498 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2049,7 +2049,11 @@ with pkgs;
   gawk-with-extensions = callPackage ../tools/text/gawk/gawk-with-extensions.nix {
     extensions = gawkextlib.full;
   };
-  gawkextlib = callPackage ../tools/text/gawk/gawkextlib.nix { };
+  gawkextlib =
+    (callPackage ../tools/text/gawk/gawkextlib.nix { })
+    // lib.optionalAttrs config.allowAliases {
+      timex = throw "'gawkextlib.timex' has been removed because the funcionality is available in the core 'time' extension"; # Added 2026-08-15
+    };
 
   gawkInteractive = gawk.override { interactive = true; };
 
