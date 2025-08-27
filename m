From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniproxy: switch to pcre2
Date: Wed, 27 Aug 2025 17:38:49 +0000
Message-ID: <437597.patch.010eaf6f1b47@nixpkgs.nixlore.dev>
In-Reply-To: <437597@nixpkgs.nixlore.dev>
References: <437597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437597/commits/010eaf6f1b47996616ec7ae4457e45d28ace7c13
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original PCRE is end-of-life. See #356387.
---
 pkgs/by-name/sn/sniproxy/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 9bc9fef31e34..0dd200f690d5 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -2,10 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchurl,
   autoreconfHook,
   gettext,
   libev,
-  pcre,
+  pcre2,
   pkg-config,
   udns,
 }:
@@ -23,6 +24,14 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./gettext-0.25.patch
+    (fetchurl {
+      name = "compat-pcre2.patch";
+      # Using Arch Linux patch because the following upstream patches do not apply cleanly:
+      # https://github.com/dlundquist/sniproxy/commit/62e621f050f79eb78598b1296a089ef88a19ea91
+      # https://github.com/dlundquist/sniproxy/commit/7fdd86c054a21f7ac62343010de20f28645b14d2
+      url = "https://gitlab.archlinux.org/archlinux/packaging/packages/sniproxy/-/raw/3272f9f0d406c51122f90708bfcc7b4ba0eb38c9/sniproxy-0.6.1-pcre2.patch?inline=false";
+      hash = "sha256-v6qdBAWXit0Zg43OsgzCTb4cSPm7gsEXVd7W8LvBgMk=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -32,7 +41,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gettext
     libev
-    pcre
+    pcre2
     udns
   ];
 
