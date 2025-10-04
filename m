From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fetchmail: 6.5.1 -> 6.5.6
Date: Sat, 04 Oct 2025 18:26:02 +0000
Message-ID: <448590.patch.c5f3b1867eef@nixpkgs.nixlore.dev>
In-Reply-To: <448590@nixpkgs.nixlore.dev>
References: <448590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448590/commits/c5f3b1867eeffc4f2423c1742f9eece2aac15e7b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-61962.

https://sourceforge.net/p/fetchmail/git/ci/6.5.6/tree/NEWS
(cherry picked from commit 49314339f51950017816aac9d50bdd3a5fe430f5)
---
 pkgs/applications/misc/fetchmail/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/fetchmail/default.nix b/pkgs/applications/misc/fetchmail/default.nix
index d5f5f33f6b18..a7ff3c629923 100644
--- a/pkgs/applications/misc/fetchmail/default.nix
+++ b/pkgs/applications/misc/fetchmail/default.nix
@@ -4,15 +4,16 @@
   fetchurl,
   openssl,
   python3,
+  pkg-config,
 }:
 
 stdenv.mkDerivation rec {
   pname = "fetchmail";
-  version = "6.5.1";
+  version = "6.5.6";
 
   src = fetchurl {
     url = "mirror://sourceforge/fetchmail/fetchmail-${version}.tar.xz";
-    sha256 = "sha256-yj/blRQcJ3rKEJvnf01FtH4D7gEAQwWN2QvBgttRjUo=";
+    hash = "sha256-7BDg4OqkFzE1WTee3nbHRhR2bYOLOUcLZkdIY6ppDas=";
   };
 
   buildInputs = [
@@ -20,6 +21,8 @@ stdenv.mkDerivation rec {
     python3
   ];
 
+  nativeBuildInputs = [ pkg-config ];
+
   configureFlags = [ "--with-ssl=${openssl.dev}" ];
 
   meta = with lib; {
