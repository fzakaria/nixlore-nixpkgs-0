From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] minimal-bootstrap: address gawk-mes FIXME
Date: Mon, 12 Jan 2026 14:28:00 +0000
Message-ID: <479367.patch.8acb221c2822@nixpkgs.nixlore.dev>
In-Reply-To: <479367@nixpkgs.nixlore.dev>
References: <479367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479367/commits/8acb221c282287d317bc95a32c96ec9f3bf80e7c
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ordinary gawk seems to work just fine, so we can remove this override.
---
 pkgs/os-specific/linux/minimal-bootstrap/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d194ed00ee64..7e7add88570f 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -138,32 +138,24 @@ lib.makeScope
         tinycc = tinycc-musl;
         gnumake = gnumake-musl;
         gnutar = gnutar-musl;
-        # FIXME: not sure why new gawk doesn't work
-        gawk = gawk-mes;
       };
 
       gcc46-cxx = callPackage ./gcc/4.6.cxx.nix {
         gcc = gcc46;
         gnumake = gnumake-musl;
         gnutar = gnutar-musl;
-        # FIXME: not sure why new gawk doesn't work
-        gawk = gawk-mes;
       };
 
       gcc10 = callPackage ./gcc/10.nix {
         gcc = gcc46-cxx;
         gnumake = gnumake-musl;
         gnutar = gnutar-latest;
-        # FIXME: not sure why new gawk doesn't work
-        gawk = gawk-mes;
       };
 
       gcc-latest = callPackage ./gcc/latest.nix {
         gcc = gcc10;
         gnumake = gnumake-musl;
         gnutar = gnutar-latest;
-        # FIXME: not sure why new gawk doesn't work
-        gawk = gawk-mes;
       };
 
       gcc-glibc = callPackage ./gcc/glibc.nix {
