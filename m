From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/61] liblangtag: 0.6.7 -> 0.6.8
Date: Sun, 07 Jun 2026 16:47:09 +0000
Message-ID: <529192.patch.361e93dd2245@nixpkgs.nixlore.dev>
In-Reply-To: <529192@nixpkgs.nixlore.dev>
References: <529192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529192/commits/361e93dd22459110c163724b482a8f35db27a1f3
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/tagoh/liblangtag/-/blob/0.6.8/NEWS
---
 pkgs/by-name/li/liblangtag/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/li/liblangtag/package.nix b/pkgs/by-name/li/liblangtag/package.nix
index c1139daa7bd6..86243172cf54 100644
--- a/pkgs/by-name/li/liblangtag/package.nix
+++ b/pkgs/by-name/li/liblangtag/package.nix
@@ -16,18 +16,18 @@
 
 stdenv.mkDerivation rec {
   pname = "liblangtag";
-  version = "0.6.7";
+  version = "0.6.8";
 
   # Artifact tarball contains lt-localealias.h needed for darwin
   src = fetchurl {
-    url = "https://bitbucket.org/tagoh/liblangtag/downloads/liblangtag-${version}.tar.bz2";
-    hash = "sha256-Xta81K4/PAXJEuYvIWzRpEEjhGFH9ymkn7VmjaUeAw4=";
+    url = "https://gitlab.com/tagoh/liblangtag/-/releases/${version}/downloads/liblangtag-${version}.tar.bz2";
+    hash = "sha256-qWl1t53dj+9tkpXAg/4/GvoaiJilcjXUBpJVreROXPI=";
   };
 
   core_zip = fetchurl {
     # please update if an update is available
-    url = "http://www.unicode.org/Public/cldr/46/core.zip";
-    hash = "sha256-+86cInWGKtJmaPs0eD/mwznz2S3f61oQoXdftYGBoV0=";
+    url = "http://www.unicode.org/Public/cldr/48/core.zip";
+    hash = "sha256-BsfGmNb9jWfO+sFaAgawEJsA4O8WNvhvhESfqVlWH3Q=";
   };
 
   language_subtag_registry = fetchurl {
@@ -66,11 +66,11 @@ stdenv.mkDerivation rec {
   ];
 
   meta = {
+    changelog = "https://gitlab.com/tagoh/liblangtag/-/blob/${version}/NEWS";
     description = "Interface library to access tags for identifying languages";
     license = lib.licenses.mpl20;
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
-    # There are links to a homepage that are broken by a BitBucket change
-    homepage = "https://bitbucket.org/tagoh/liblangtag/overview";
+    homepage = "https://gitlab.com/tagoh/liblangtag";
   };
 }
