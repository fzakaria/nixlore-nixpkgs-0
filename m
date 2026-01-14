From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] minimal-bootstrap: address gawk-mes FIXME
Date: Wed, 14 Jan 2026 17:13:01 +0000
Message-ID: <480093.patch.f76e37718d8e@nixpkgs.nixlore.dev>
In-Reply-To: <480093@nixpkgs.nixlore.dev>
References: <480093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480093/commits/f76e37718d8e85fe03febf351b5a806e9966b502
X-GitHub-Login: Gskartwii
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
