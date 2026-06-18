From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ndisc6: modernize and adopt
Date: Thu, 18 Jun 2026 22:27:32 +0000
Message-ID: <533125.patch.9fc012c17f94@nixpkgs.nixlore.dev>
In-Reply-To: <533125@nixpkgs.nixlore.dev>
References: <533125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533125/commits/9fc012c17f94d8670270b3f3f75e4817a0f7c651
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nd/ndisc6/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndisc6/package.nix b/pkgs/by-name/nd/ndisc6/package.nix
index 19ebae4cff9e..6a9f22e6958b 100644
--- a/pkgs/by-name/nd/ndisc6/package.nix
+++ b/pkgs/by-name/nd/ndisc6/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   perl,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -11,11 +12,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.remlab.net/files/ndisc6/ndisc6-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";
+    hash = "sha256-Hy+y3BFydwqloJ05c4pE2LdTzF4uJeMGynhoL5/qC08=";
   };
 
   buildInputs = [ perl ];
 
+  nativeBuildInputs = [ perl ];
+
   configureFlags = [
     "--sysconfdir=/etc"
     "--localstatedir=/var"
@@ -27,10 +30,16 @@ stdenv.mkDerivation (finalAttrs: {
     "localstatedir=$(TMPDIR)"
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   meta = {
     homepage = "https://www.remlab.net/ndisc6/";
     description = "Small collection of useful tools for IPv6 networking";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ aiyion ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
   };
