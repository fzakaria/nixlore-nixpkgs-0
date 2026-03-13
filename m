From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libptytty: update src url
Date: Fri, 13 Mar 2026 16:39:11 +0000
Message-ID: <499606.patch.a59c59815bed@nixpkgs.nixlore.dev>
In-Reply-To: <499606@nixpkgs.nixlore.dev>
References: <499606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499606/commits/a59c59815bed494da4766d5f72dcb695f4200e8c
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of writing, http://dist.schmorp.de/libptytty/ redirects to
https://www.anthropic.com//<random number>

This commit changes the src url to github/yusiwen/libptytti,
specifically the commit labeled '2.0'. The sha256sum of
lib/libptytty.so.0 remains unchanged.
---
 pkgs/by-name/li/libptytty/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libptytty/package.nix b/pkgs/by-name/li/libptytty/package.nix
index 8c2308d6fa0b..881c89a4522c 100644
--- a/pkgs/by-name/li/libptytty/package.nix
+++ b/pkgs/by-name/li/libptytty/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchurl,
+  fetchFromGitHub,
   cmake,
 }:
 
@@ -15,9 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "libptytty";
   version = "2.0";
 
-  src = fetchurl {
-    url = "http://dist.schmorp.de/libptytty/libptytty-${finalAttrs.version}.tar.gz";
-    sha256 = "1xrikmrsdkxhdy9ggc0ci6kg5b1hn3bz44ag1mk5k1zjmlxfscw0";
+  src = fetchFromGitHub {
+    owner = "yusiwen";
+    repo = "libptytty";
+    rev = "b9694ea18e0dbd78213f55233a430325c13ad63e";
+    hash = "sha256-Yyq0n/UqkRWNTatVAz/QEhBaWyO8nhHuIZkob2rwC70=";
   };
 
   nativeBuildInputs = [ cmake ];
