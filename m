From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] libsemanage: 3.8.1 -> 3.10
Date: Sun, 01 Feb 2026 03:03:33 +0000
Message-ID: <485821.patch.35c4ba2c71ac@nixpkgs.nixlore.dev>
In-Reply-To: <485821@nixpkgs.nixlore.dev>
References: <485821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485821/commits/35c4ba2c71ac11a57f339bf77777446dc0a0fa87
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libsemanage/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/li/libsemanage/package.nix b/pkgs/by-name/li/libsemanage/package.nix
index 9b97ce3d3b3b..c0423d7ef3e5 100644
--- a/pkgs/by-name/li/libsemanage/package.nix
+++ b/pkgs/by-name/li/libsemanage/package.nix
@@ -9,19 +9,19 @@
   libselinux,
   bzip2,
   audit,
-  enablePython ? true,
+  enablePython ? !stdenv.hostPlatform.isStatic,
   swig ? null,
   python3 ? null,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libsemanage";
-  version = "3.8.1";
+  version = "3.10";
   inherit (libsepol) se_url;
 
   src = fetchurl {
-    url = "${se_url}/${version}/libsemanage-${version}.tar.gz";
-    sha256 = "sha256-ezkSeyGcxwv9k1pK9rDyuoPUs1yRbyU8fpQsI6tJDwc=";
+    url = "${finalAttrs.se_url}/${finalAttrs.version}/libsemanage-${finalAttrs.version}.tar.gz";
+    hash = "sha256-GXiJTEFHaa13Q40miG6q4/t7t0V47ypa0xMMictcsf4=";
   };
 
   outputs = [
@@ -60,6 +60,9 @@ stdenv.mkDerivation rec {
     "PYPREFIX=python"
     "PYTHONLIBDIR=$(py)/${python3.sitePackages}"
     "DEFAULT_SEMANAGE_CONF_LOCATION=$(out)/etc/selinux/semanage.conf"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isStatic [
+    "DISABLE_SHARED=y"
   ];
 
   # The following turns the 'clobbered' error into a warning
@@ -80,4 +83,4 @@ stdenv.mkDerivation rec {
     description = "Policy management tools for SELinux";
     license = lib.licenses.lgpl21;
   };
-}
+})
