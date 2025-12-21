From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orangefs: update src to not 404
Date: Sun, 21 Dec 2025 17:29:58 +0000
Message-ID: <473028.patch.ff5be2faef2d@nixpkgs.nixlore.dev>
In-Reply-To: <473028@nixpkgs.nixlore.dev>
References: <473028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473028/commits/ff5be2faef2df5efc1c339ef8c72d68cb9c90baa
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orangefs/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/or/orangefs/package.nix b/pkgs/by-name/or/orangefs/package.nix
index b6118d73d3d2..ab20bd809011 100644
--- a/pkgs/by-name/or/orangefs/package.nix
+++ b/pkgs/by-name/or/orangefs/package.nix
@@ -12,15 +12,18 @@
   perl,
   tcsh,
   nixosTests,
+  fetchFromGitHub,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "orangefs";
   version = "2.9.8";
 
-  src = fetchurl {
-    url = "http://download.orangefs.org/current/source/orangefs-${finalAttrs.version}.tar.gz";
-    hash = "sha256-WJ97bEyOqblrYUJ/kAWtC+JYy0NwK0fZ8wTIEoyiXjA=";
+  src = fetchFromGitHub {
+    repo = "orangefs";
+    owner = "waltligon";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-Lq1BqIxZh2RTG/Tfc5nvMtdJxq7CTbMurUctQ5+6O74=";
   };
 
   patches = [
@@ -55,8 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     # perl interpreter needs to be fixed or build fails
     patchShebangs ./src/apps/admin/pvfs2-genconfig
 
-    # symlink points to a location in /usr
-    rm ./src/client/webpack/ltmain.sh
   '';
 
   configureFlags = [
