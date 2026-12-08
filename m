From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pappl: modernize; enable Darwin
Date: Tue, 08 Dec 2026 18:42:16 +0000
Message-ID: <599528.patch.8a003bdd70ba@nixpkgs.nixlore.dev>
In-Reply-To: <599528@nixpkgs.nixlore.dev>
References: <599528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599528/commits/8a003bdd70bacfe77c09a9fc25cb98676e9859cb
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: NotAShelf <raf@notashelf.dev>
Change-Id: I0f023f6ed60b7e996d319d92aa9c873f6a6a6964
---
 pkgs/by-name/pa/pappl/package.nix | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/pappl/package.nix b/pkgs/by-name/pa/pappl/package.nix
index 15a94b57ac54..585da56cc9ca 100644
--- a/pkgs/by-name/pa/pappl/package.nix
+++ b/pkgs/by-name/pa/pappl/package.nix
@@ -9,6 +9,7 @@
   libjpeg,
   libpng,
   libusb1,
+  openssl,
   pkg-config,
   withPAMSupport ? true,
   pam,
@@ -18,6 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "pappl";
   version = "1.4.13";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "pappl";
@@ -42,6 +45,14 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  postPatch = lib.optionalString finalAttrs.doCheck ''
+    # Exercise IPP over loopback without relying on the build host's hostname.
+    substituteInPlace testsuite/testpappl.c \
+      --replace-fail 'papplSystemAddListeners(system, NULL);' 'if (!papplSystemAddListeners(system, "127.0.0.1")) return (1);' \
+      --replace-fail 'connect_to_printer(system, true,' 'connect_to_printer(system, false,' \
+      --replace-fail '  _papplSystemStatusUI(system);' ""
+  '';
+
   outputs = [
     "out"
     "dev"
@@ -58,18 +69,18 @@ stdenv.mkDerivation (finalAttrs: {
     libusb1
     zlib
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    # upstream mentions these are not needed for Mac
-    # see: https://github.com/michaelrsweet/pappl#requirements
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     avahi
     gnutls
   ]
-  ++ lib.optionals withPAMSupport [
-    pam
-  ];
+  ++ lib.optional stdenv.hostPlatform.isDarwin openssl
+  ++ lib.optional withPAMSupport pam;
+
+  # PAPPL defaults to universal binaries, but Nix dependencies are single-arch.
+  configureFlags = lib.optional stdenv.hostPlatform.isDarwin "OPTIM=-arch ${stdenv.hostPlatform.darwinArch}";
 
-  # testing requires some networking
-  # doCheck = true;
+  doCheck = true;
+  __darwinAllowLocalNetworking = stdenv.hostPlatform.isDarwin && finalAttrs.doCheck;
 
   doInstallCheck = true;
   installCheckPhase = ''
@@ -84,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "pappl-makeresheader";
     homepage = "https://github.com/michaelrsweet/pappl";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.linux; # should also work for darwin, but requires additional work
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     # FIXME: The upstream CVE fix requires long to be wider than int.
     broken = stdenv.hostPlatform.is32bit;
     maintainers = [ lib.maintainers.NotAShelf ];
