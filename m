From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] rtmpdump: fix pkg-config include directory
Date: Thu, 20 Aug 2026 07:06:42 +0000
Message-ID: <554614.patch.4b38845072b8@nixpkgs.nixlore.dev>
In-Reply-To: <554614@nixpkgs.nixlore.dev>
References: <554614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554614/commits/4b38845072b859992c4d437256d0707ee957e17f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtmpdump/package.nix | 38 ++++++++++++++++++++++++++--
 1 file changed, 36 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index b84a0f644b31..b70006410d9c 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchgit,
+  testers,
+  versionCheckHook,
   zlib,
   gnutlsSupport ? false,
   gnutls,
@@ -12,7 +14,7 @@
 
 assert (gnutlsSupport || opensslSupport);
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rtmpdump";
   version = "2.6";
 
@@ -23,6 +25,18 @@ stdenv.mkDerivation {
     hash = "sha256-rwMA9eougKnkpG+fe6vZIwOBt2CC1d9qI9a079EbE5o=";
   };
 
+  postPatch = ''
+    for file in rtmp{dump.1,gw.8}{,.html} librtmp/librtmp.3{,.html}; do
+      substituteInPlace "$file" \
+        --replace-fail "RTMPDump v2.4" "RTMPDump v${finalAttrs.version}"
+    done
+
+    for file in Makefile librtmp/Makefile; do
+      substituteInPlace "$file" \
+        --replace-fail "VERSION=v2.4" "VERSION=v${finalAttrs.version}"
+    done
+  '';
+
   preBuild = ''
     makeFlagsArray+=(CC="$CC")
   '';
@@ -44,18 +58,38 @@ stdenv.mkDerivation {
   ]
   ++ lib.optional opensslSupport openssl;
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--help";
+  doInstallCheck = true;
+
   outputs = [
     "out"
     "dev"
   ];
 
+  # incdir hardcoded to ${prefix}/include, but we move includes to -dev
+  # pkg-config version field is specified without "v" prefix
+  postFixup = ''
+    substituteInPlace $dev/lib/pkgconfig/librtmp.pc \
+      --replace-fail 'incdir=''${prefix}/include' "incdir=$dev/include" \
+      --replace-fail 'Version: v${finalAttrs.version}' 'Version: ${finalAttrs.version}'
+  '';
+
   separateDebugInfo = true;
 
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
   meta = {
     description = "Toolkit for RTMP streams";
     homepage = "https://rtmpdump.mplayerhq.hu/";
+    changelog = "https://rtmpdump.mplayerhq.hu/ChangeLog";
     license = lib.licenses.gpl2Plus;
+    mainProgram = "rtmpdump";
+    pkgConfigModules = [ "librtmp" ];
     platforms = lib.platforms.unix;
     maintainers = [ ];
   };
-}
+})
