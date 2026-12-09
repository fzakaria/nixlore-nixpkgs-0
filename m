From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pmutils: enable strictDeps, structuredAttrs, modernize
Date: Wed, 09 Dec 2026 22:58:03 +0000
Message-ID: <600077.patch.9dd6cce7be19@nixpkgs.nixlore.dev>
In-Reply-To: <600077@nixpkgs.nixlore.dev>
References: <600077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600077/commits/9dd6cce7be191b931574f7c8eb25cf39f391ae72
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pm/pmutils/package.nix | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pm/pmutils/package.nix b/pkgs/by-name/pm/pmutils/package.nix
index ee99c848aefc..c8d4aaea5b8d 100644
--- a/pkgs/by-name/pm/pmutils/package.nix
+++ b/pkgs/by-name/pm/pmutils/package.nix
@@ -9,6 +9,8 @@
   procps,
   kbd,
   dbus,
+  bashNonInteractive,
+  testers,
 }:
 
 let
@@ -33,23 +35,29 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://pm-utils.freedesktop.org/releases/pm-utils-${finalAttrs.version}.tar.gz";
-    sha256 = "02qc6zaf7ams6qcc470fwb6jvr4abv3lrlx16clqpn36501rkn4f";
+    hash = "sha256-jtiZAyhm2IspM6HTTMdeiuQtzeIOHMIYNrqq49Q3DAs=";
   };
 
+  buildInputs = [
+    bashNonInteractive
+  ];
+
+  strictDeps = true;
+
   configureFlags = [ "--sysconfdir=/etc" ];
 
   preConfigure = ''
     # Install the manpages (xmlto isn't really needed).
-    substituteInPlace man/Makefile.in --replace '@HAVE_XMLTO_TRUE@' ""
+    substituteInPlace man/Makefile.in --replace-fail '@HAVE_XMLTO_TRUE@' ""
 
     # Set the PATH properly.
-    substituteInPlace pm/pm-functions.in --replace '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
+    substituteInPlace pm/pm-functions.in --replace-fail '/sbin:/usr/sbin:/bin:/usr/bin' '$PATH:${binPath}:${sbinPath}'
 
-    substituteInPlace src/pm-action.in --replace 'tr ' '${coreutils}/bin/tr '
+    substituteInPlace src/pm-action.in --replace-fail 'tr ' '${lib.getExe' coreutils "tr"} '
 
-    substituteInPlace pm/sleep.d/00logging --replace /bin/uname "$(type -P uname)"
+    substituteInPlace pm/sleep.d/00logging --replace-fail /bin/uname "${lib.getExe' coreutils "uname"}"
 
-    substituteInPlace pm/sleep.d/90clock --replace /sbin/hwclock hwclock
+    substituteInPlace pm/sleep.d/90clock --replace-fail /sbin/hwclock hwclock
   '';
 
   postInstall = ''
@@ -61,10 +69,15 @@ stdenv.mkDerivation (finalAttrs: {
     rm $out/lib/pm-utils/power.d/{journal-commit,readahead}
   '';
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://pm-utils.freedesktop.org/wiki/";
     description = "Small collection of scripts that handle suspend and resume on behalf of HAL";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "pm-utils" ];
   };
 })
