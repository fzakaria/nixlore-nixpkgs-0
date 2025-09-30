From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] flex: fix cygwin build
Date: Tue, 30 Sep 2025 16:24:15 +0000
Message-ID: <447520.patch.e846b2b78ba9@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/e846b2b78ba99324f7264bb682f55c6a35855717
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/parsing/flex/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
index fb1b9a601ac3..6f1c69680ce7 100644
--- a/pkgs/development/tools/parsing/flex/default.nix
+++ b/pkgs/development/tools/parsing/flex/default.nix
@@ -7,6 +7,7 @@
   m4,
   autoreconfHook,
   help2man,
+  gettext,
 }:
 
 # Avoid 'fetchpatch' to allow 'flex' to be used as a possible 'gcc'
@@ -51,7 +52,11 @@ stdenv.mkDerivation rec {
     autoreconfHook
     help2man
   ];
-  buildInputs = [ bison ];
+  # TODO: instead of adding gettext, maybe just enable strictDeps?
+  # gettext on cygwin includes libintl, which is found through
+  # nativeBuildInputs, but if it's not in buildInputs it's unable to find
+  # cygintl-8.dll.
+  buildInputs = [ bison ] ++ lib.optional stdenv.hostPlatform.isCygwin gettext;
   propagatedBuildInputs = [ m4 ];
 
   preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
@@ -59,7 +64,11 @@ stdenv.mkDerivation rec {
     export ac_cv_func_realloc_0_nonnull=yes
   '';
 
-  postConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isCygwin) ''
+  configureFlags =
+    # from flex.cygport
+    lib.optional stdenv.hostPlatform.isCygwin "--disable-shared";
+
+  postConfigure = lib.optionalString (stdenv.hostPlatform.isDarwin) ''
     sed -i Makefile -e 's/-no-undefined//;'
   '';
 
