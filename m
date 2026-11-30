From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libshout: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 16:22:44 +0000
Message-ID: <595650.patch.3f44eb6c354c@nixpkgs.nixlore.dev>
In-Reply-To: <595650@nixpkgs.nixlore.dev>
References: <595650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595650/commits/3f44eb6c354c471ddccd13fe13e02f4376ccf83b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libshout/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libshout/package.nix b/pkgs/by-name/li/libshout/package.nix
index eaa63bb6206e..ca4306593309 100644
--- a/pkgs/by-name/li/libshout/package.nix
+++ b/pkgs/by-name/li/libshout/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   fetchpatch,
+  testers,
   pkg-config,
   openssl,
   libvorbis,
@@ -18,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.xiph.org/releases/libshout/libshout-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-OcvU8O/f3cl1XYghfkf48tcQj6dn+dWKK6JqFtj3yRA=";
+    hash = "sha256-OcvU8O/f3cl1XYghfkf48tcQj6dn+dWKK6JqFtj3yRA=";
   };
 
   patches = [
@@ -49,6 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
     speex
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Icecast C language bindings";
 
@@ -62,6 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ jcumming ];
     mainProgram = "shout";
+    pkgConfigModules = [ "shout" ];
     platforms = with lib.platforms; unix;
   };
 })
