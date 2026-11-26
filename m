From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mpg123: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 11:26:17 +0000
Message-ID: <593579.patch.c02d5ddcd5af@nixpkgs.nixlore.dev>
In-Reply-To: <593579@nixpkgs.nixlore.dev>
References: <593579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593579/commits/c02d5ddcd5af518bbba294da50bdb50733de89ab
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpg123/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/mp/mpg123/package.nix b/pkgs/by-name/mp/mpg123/package.nix
index 9654511ecf76..e535b138a017 100644
--- a/pkgs/by-name/mp/mpg123/package.nix
+++ b/pkgs/by-name/mp/mpg123/package.nix
@@ -15,6 +15,7 @@
   withConplay ? !stdenv.hostPlatform.isWindows,
   perl,
   writeScript,
+  testers,
 }:
 
 assert withConplay -> !libOnly;
@@ -92,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
           pcre2grep -o1 '<a href="download/mpg123-([0-9.]+).tar.bz2">')"
       update-source-version ${finalAttrs.pname} "$new_version"
     '';
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
   };
 
   __structuredAttrs = true;
@@ -102,5 +104,10 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Only;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    pkgConfigModules = [
+      "libmpg123"
+      "libout123"
+      "libsyn123"
+    ];
   };
 })
