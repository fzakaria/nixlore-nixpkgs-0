From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] w3m: modernize
Date: Tue, 01 Dec 2026 11:56:18 +0000
Message-ID: <596075.patch.7823bacb9c51@nixpkgs.nixlore.dev>
In-Reply-To: <596075@nixpkgs.nixlore.dev>
References: <596075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596075/commits/7823bacb9c51fef67ed216cff2192ee95b41f442
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* Build mktable from finalAttrs.src instead of the top-level w3m, so
  that overrides of src also apply to it, and expose it as
  passthru.mktable with explicit buildPackages dependencies
* Replace testers.testVersion with versionCheckHook
* Use lib.getExe
* Use substituteInPlace --replace-fail
* Document why AR has to be overridden
* Reorder attributes
---
 pkgs/by-name/w3/w3m/package.nix | 118 ++++++++++++++++----------------
 1 file changed, 60 insertions(+), 58 deletions(-)

diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index 6fe49db881de..759db5bcf6a7 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -20,30 +20,11 @@
   man,
   pkg-config,
   buildPackages,
-  w3m,
   nixosTests,
-  testers,
   updateAutotoolsGnuConfigScriptsHook,
+  versionCheckHook,
 }:
 
-let
-  mktable = buildPackages.stdenv.mkDerivation {
-    name = "w3m-mktable";
-    inherit (w3m) src;
-    nativeBuildInputs = [
-      pkg-config
-    ];
-    buildInputs = [
-      buildPackages.boehmgc
-    ];
-    strictDeps = true;
-    __structuredAttrs = true;
-    makeFlags = [ "mktable" ];
-    installPhase = ''
-      install -D mktable $out/bin/mktable
-    '';
-  };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "w3m";
   version = "0.5.6";
@@ -51,6 +32,11 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
   strictDeps = true;
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   src = fetchFromSourcehut {
     owner = "~rkta";
     repo = "w3m";
@@ -58,23 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-VJztcvcmmA8f5RJ+NEYjPE8CGEfCRRjQ+fuF0UpY+sA=";
   };
 
-  env = {
-    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isSunOS "-lsocket -lnsl";
-
-    # we must set these so that the generated files (e.g. w3mhelp.cgi) contain
-    # the correct paths.
-    PERL = "${perl}/bin/perl";
-    MAN = "${man}/bin/man";
-  };
-
-  makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
-
-  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    ln -s ${mktable}/bin/mktable mktable
-    # stop make from recompiling mktable
-    sed -i -e 's!mktable.*:.*!mktable:!' Makefile.in
-  '';
-
   # updateAutotoolsGnuConfigScriptsHook necessary to build on FreeBSD native pending inclusion of
   # https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0
   nativeBuildInputs = [
@@ -82,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     updateAutotoolsGnuConfigScriptsHook
   ];
+
   buildInputs = [
     # for patchShebangs of w3mdict.cgi
     bashNonInteractive
@@ -95,12 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional graphicsSupport imlib2
   ++ lib.optional x11Support libx11;
 
-  strictDeps = true;
-
-  postInstall = lib.optionalString graphicsSupport ''
-    ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
-  '';
-
   configureFlags =
     let
       imageBackends = [ "fb" ] ++ lib.optional x11Support "x11";
@@ -117,29 +81,67 @@ stdenv.mkDerivation (finalAttrs: {
       "ac_cv_func_setpgrp_void=${lib.boolToYesNo (!stdenv.hostPlatform.isBSD)}"
     ];
 
+  # The Makefiles hardcode AR=ar, so it has to be overridden on the command
+  # line for cross-compilation.
+  makeFlags = [ "AR=${stdenv.cc.bintools.targetPrefix}ar" ];
+
+  env = {
+    NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isSunOS "-lsocket -lnsl";
+
+    # we must set these so that the generated files (e.g. w3mhelp.cgi) contain
+    # the correct paths.
+    PERL = lib.getExe perl;
+    MAN = lib.getExe man;
+  };
+
+  postPatch = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
+    ln -s ${lib.getExe finalAttrs.passthru.mktable} mktable
+    # stop make from recompiling mktable
+    sed -i -e 's!mktable.*:.*!mktable:!' Makefile.in
+  '';
+
   preConfigure = ''
-    substituteInPlace ./configure --replace-fail "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path
-    substituteInPlace ./configure --replace-fail /usr /no-such-path
+    substituteInPlace ./configure \
+      --replace-fail "/lib /usr/lib /usr/local/lib /usr/ucblib /usr/ccslib /usr/ccs/lib /lib64 /usr/lib64" /no-such-path \
+      --replace-fail /usr /no-such-path
   '';
 
-  outputs = [
-    "out"
-    "man"
-  ];
+  postInstall = lib.optionalString graphicsSupport ''
+    ln -s $out/libexec/w3m/w3mimgdisplay $out/bin
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-version";
 
-  enableParallelBuilding = false;
+  passthru = {
+    # mktable is run at build time to generate tables, so it must be built
+    # for the build platform when cross-compiling.
+    mktable = buildPackages.stdenv.mkDerivation {
+      pname = "w3m-mktable";
+      inherit (finalAttrs) version src;
 
-  passthru.tests = {
-    inherit (nixosTests) w3m;
+      __structuredAttrs = true;
+      strictDeps = true;
 
-    version = testers.testVersion {
-      inherit (finalAttrs) version;
-      package = w3m;
-      command = "w3m -version";
+      nativeBuildInputs = [ pkg-config ];
+      buildInputs = [ buildPackages.boehmgc ];
+
+      makeFlags = [ "mktable" ];
+
+      installPhase = ''
+        runHook preInstall
+        install -D mktable $out/bin/mktable
+        runHook postInstall
+      '';
+
+      meta.mainProgram = "mktable";
     };
-  };
 
-  __structuredAttrs = true;
+    tests = {
+      inherit (nixosTests) w3m;
+    };
+  };
 
   meta = {
     homepage = "https://git.sr.ht/~rkta/w3m";
