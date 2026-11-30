From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraw1394: enable strictDeps, __structuredAttrs, modernize
Date: Mon, 30 Nov 2026 16:00:55 +0000
Message-ID: <595637.patch.54c121e7aafd@nixpkgs.nixlore.dev>
In-Reply-To: <595637@nixpkgs.nixlore.dev>
References: <595637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595637/commits/54c121e7aafda0b9db26ca0872500f922b4d698e
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No change in CA hash of the output (when cherry-picked onto master).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libraw1394/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libraw1394/package.nix b/pkgs/by-name/li/libraw1394/package.nix
index a752f4dc9175..5f13c652f285 100644
--- a/pkgs/by-name/li/libraw1394/package.nix
+++ b/pkgs/by-name/li/libraw1394/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -10,13 +11,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://kernel/linux/libs/ieee1394/libraw1394-${finalAttrs.version}.tar.gz";
-    sha256 = "0z5md84941ky5l7afayx2z6j0sk0mildxbjajq6niznd44ky7i6x";
+    hash = "sha256-3cTjJyHN/mgNlkqu3misYGogzRfdK6cOLX4GkghqtXw=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   meta = {
     description = "Library providing direct access to the IEEE 1394 bus through the Linux 1394 subsystem's raw1394 user space interface";
     homepage = "https://ieee1394.wiki.kernel.org/index.php/Libraries#libraw1394";
     license = lib.licenses.lgpl21Plus;
+    pkgConfigModules = [ "libraw1394" ];
     platforms = lib.platforms.linux;
   };
 })
