From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/36] tcl.mkTclDerivation: enable strictDeps, fix and clean affected packages
Date: Mon, 10 Aug 2026 13:22:44 +0000
Message-ID: <551143.patch.194487497c0d@nixpkgs.nixlore.dev>
In-Reply-To: <551143@nixpkgs.nixlore.dev>
References: <551143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551143/commits/194487497c0d3570c8db83e0e5d7f513e179119c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nagelfar/package.nix                       | 2 ++
 pkgs/by-name/re/remind/package.nix                         | 5 +++++
 pkgs/by-name/sc/scid-vs-pc/package.nix                     | 2 ++
 pkgs/by-name/sc/scid/package.nix                           | 2 ++
 pkgs/development/interpreters/tcl/mk-tcl-derivation.nix    | 2 ++
 pkgs/development/tcl-modules/by-name/cf/cffi/package.nix   | 2 --
 pkgs/development/tcl-modules/by-name/ex/expect/package.nix | 2 --
 .../development/tcl-modules/by-name/tc/tclcurl/package.nix | 7 ++++---
 pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix | 5 +++++
 .../tcl-modules/by-name/tc/tclmagick/package.nix           | 4 ++++
 pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix  | 4 ++++
 .../tcl-modules/by-name/ya/yajl-tcl/package.nix            | 2 --
 pkgs/development/tcl-modules/critcl/default.nix            | 2 ++
 13 files changed, 32 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/na/nagelfar/package.nix b/pkgs/by-name/na/nagelfar/package.nix
index 5595fbb44fe7..e898433a4469 100644
--- a/pkgs/by-name/na/nagelfar/package.nix
+++ b/pkgs/by-name/na/nagelfar/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchurl,
+  bashNonInteractive,
   tcl,
   tclPackages,
   tk,
@@ -18,6 +19,7 @@ tcl.mkTclDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    bashNonInteractive
     tcl
     tclPackages.tcllib
     tk
diff --git a/pkgs/by-name/re/remind/package.nix b/pkgs/by-name/re/remind/package.nix
index abb561a7d90a..567713b94e5b 100644
--- a/pkgs/by-name/re/remind/package.nix
+++ b/pkgs/by-name/re/remind/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchzip,
   gitUpdater,
+  bashNonInteractive,
   tk,
   tclPackages,
   tcl,
@@ -23,6 +24,10 @@ tcl.mkTclDerivation (finalAttrs: {
     hash = "sha256-R6kceXLzg5CRMYAgMyhnmKxWT49ayXIFm/IpXuDgl8I=";
   };
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   propagatedBuildInputs = lib.optionals withGui [
     tclPackages.tcllib
     tk
diff --git a/pkgs/by-name/sc/scid-vs-pc/package.nix b/pkgs/by-name/sc/scid-vs-pc/package.nix
index b55ad69aff39..da02305d4768 100644
--- a/pkgs/by-name/sc/scid-vs-pc/package.nix
+++ b/pkgs/by-name/sc/scid-vs-pc/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchurl,
   tcl,
+  bashNonInteractive,
   tk,
   libx11,
   zlib,
@@ -29,6 +30,7 @@ tcl.mkTclDerivation (finalAttrs: {
     which
   ];
   buildInputs = [
+    bashNonInteractive
     tk
     libx11
     zlib
diff --git a/pkgs/by-name/sc/scid/package.nix b/pkgs/by-name/sc/scid/package.nix
index a1e6f522f0b8..a7c421af5740 100644
--- a/pkgs/by-name/sc/scid/package.nix
+++ b/pkgs/by-name/sc/scid/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   tcl,
+  bashNonInteractive,
   tk,
   libx11,
   zlib,
@@ -30,6 +31,7 @@ tcl.mkTclDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    bashNonInteractive
     tk
     libx11
     zlib
diff --git a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
index 33897cdd1c96..d3621d4b5899 100644
--- a/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
+++ b/pkgs/development/interpreters/tcl/mk-tcl-derivation.nix
@@ -56,6 +56,8 @@ lib.extendMkDerivation {
 
         propagatedBuildInputs = args.propagatedBuildInputs or [ ] ++ [ tcl ];
 
+        strictDeps = true;
+
         # Run tests after install, at which point we've done all TCLLIBPATH setup
         doCheck = false;
         doInstallCheck = args.doCheck or (args.doInstallCheck or false);
diff --git a/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix b/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix
index 4d9b51e57592..2e235b892e80 100644
--- a/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix
+++ b/pkgs/development/tcl-modules/by-name/cf/cffi/package.nix
@@ -15,8 +15,6 @@ mkTclDerivation (finalAttrs: {
     hash = "sha256-IcoDZu2P+yafntDNeDZS3NSwFuRgZgIBZCLhCdIY+6g=";
   };
 
-  strictDeps = true;
-
   patches = [
     # https://github.com/apnadkarni/tclh/pull/2
     ./efscorrupted-euclean.patch
diff --git a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
index ffedb36c9970..bf488e68f8ac 100644
--- a/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ex/expect/package.nix
@@ -40,8 +40,6 @@ tcl.mkTclDerivation (finalAttrs: {
 
   __structuredAttrs = true;
 
-  strictDeps = true;
-
   postInstall = ''
     tclWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ tcl ]})
     ${lib.optionalString stdenv.hostPlatform.isDarwin "tclWrapperArgs+=(--prefix DYLD_LIBRARY_PATH : $out/lib/expect${finalAttrs.version})"}
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
index 1eedeb1a2caa..fb5fd29e6d0b 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclcurl/package.nix
@@ -17,10 +17,11 @@ mkTclDerivation (finalAttrs: {
     hash = "sha256-XQuP+SiqvGX3ckBShUxsGBADjV3QdvYpU4hW6LMbMMQ=";
   };
 
-  buildInputs = [ curl ];
+  nativeBuildInputs = [
+    curl # for curl-config
+  ];
 
-  # Uses curl-config
-  strictDeps = false;
+  buildInputs = [ curl ];
 
   makeFlags = [ "LDFLAGS=-lcurl" ];
 
diff --git a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
index 45297e2aec47..3cce7b249a90 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tcllib/package.nix
@@ -4,6 +4,7 @@
   mkTclDerivation,
   critcl,
   withCritcl ? true,
+  bashNonInteractive,
 }:
 
 mkTclDerivation (finalAttrs: {
@@ -17,6 +18,10 @@ mkTclDerivation (finalAttrs: {
 
   nativeBuildInputs = lib.optional withCritcl critcl;
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
   buildFlags = [ "all" ] ++ lib.optional withCritcl "critcl";
 
   # Tcllib contains a huge amount of Tcl packages:
diff --git a/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
index 34423b623f79..7732276d140a 100644
--- a/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tc/tclmagick/package.nix
@@ -18,6 +18,10 @@ mkTclDerivation (finalAttrs: {
 
   sourceRoot = finalAttrs.src.name + "/TclMagick";
 
+  nativeBuildInputs = [
+    graphicsmagick # for GraphicsMagickWand-config script
+  ];
+
   buildInputs = [
     graphicsmagick
     tk
diff --git a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
index 09f1a9ca08c1..999fe8834bea 100644
--- a/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
+++ b/pkgs/development/tcl-modules/by-name/tk/tkimg/package.nix
@@ -23,6 +23,10 @@ tcl.mkTclDerivation (finalAttrs: {
     "--with-tkinclude=${tk.dev}/include"
   ];
 
+  nativeBuildInputs = [
+    tcllib # for dtplite
+  ];
+
   buildInputs = [
     libx11
     tcllib
diff --git a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
index 742d28cfbd87..84b819f0607a 100644
--- a/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
+++ b/pkgs/development/tcl-modules/by-name/ya/yajl-tcl/package.nix
@@ -18,8 +18,6 @@ mkTclDerivation (finalAttrs: {
     hash = "sha256-MKm/cfZxPoxpsHuZf9qSXZXzdFbDb7IGeJgMHGh9bcE=";
   };
 
-  strictDeps = true;
-
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
diff --git a/pkgs/development/tcl-modules/critcl/default.nix b/pkgs/development/tcl-modules/critcl/default.nix
index bb3ede8aa647..74983e68517d 100644
--- a/pkgs/development/tcl-modules/critcl/default.nix
+++ b/pkgs/development/tcl-modules/critcl/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   mkTclDerivation,
+  bashNonInteractive,
   tcl,
   tcllib,
 }:
@@ -18,6 +19,7 @@ mkTclDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    bashNonInteractive
     tcl
     tcllib
   ];
