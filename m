From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiec61883: enable strictDeps, enable structuredAttrs, modernize
Date: Thu, 10 Dec 2026 11:28:22 +0000
Message-ID: <600296.patch.7180236ff304@nixpkgs.nixlore.dev>
In-Reply-To: <600296@nixpkgs.nixlore.dev>
References: <600296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600296/commits/7180236ff3045c0d1d801170a72677f6029afbed
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiec61883/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/li/libiec61883/package.nix b/pkgs/by-name/li/libiec61883/package.nix
index 46a58b9960e5..2e5e1a3c688e 100644
--- a/pkgs/by-name/li/libiec61883/package.nix
+++ b/pkgs/by-name/li/libiec61883/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   pkg-config,
   libraw1394,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,9 +21,16 @@ stdenv.mkDerivation (finalAttrs: {
 
   propagatedBuildInputs = [ libraw1394 ];
 
+  strictDeps = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://www.linux1394.org";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.linux;
+    pkgConfigModules = [ "libiec61883" ];
   };
 })
