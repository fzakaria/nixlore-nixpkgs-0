From: "Varun Biniwale" <vbiniwale@qumulo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] binutils: add zstdSupport option
Date: Mon, 27 Jul 2026 21:24:49 +0000
Message-ID: <546439.patch.dd2f2850dc2b@nixpkgs.nixlore.dev>
In-Reply-To: <546439@nixpkgs.nixlore.dev>
References: <546439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546439/commits/dd2f2850dc2b5714642933caa2cb63e033810c6f
X-GitHub-Login: varun-qumulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

binutils reads and writes zstd-compressed ELF debug sections when built
against libzstd (--with-zstd). Off by default: binutils is rebuilt
during the stdenv bootstrap, whose package set cannot provide zstd, and
enabling it by default would be a mass rebuild.

Assisted-by: Claude Code (Claude Fable 5)
---
 pkgs/development/tools/misc/binutils/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
index 05f863742d31..22a78ac143c4 100644
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -14,8 +14,10 @@ in
   lib,
   noSysDirs,
   perl,
+  pkg-config,
   runCommand,
   zlib,
+  zstd,
 
   enableGold ? withGold stdenv.targetPlatform,
   enableGoldDefault ? false,
@@ -24,6 +26,8 @@ in
   enableShared ? (!stdenv.hostPlatform.isStatic && !stdenv.hostPlatform.isCygwin),
   # WARN: Enabling all targets increases output size to a multiple.
   withAllTargets ? false,
+  # Off by default: the stdenv bootstrap rebuilds binutils and cannot build zstd.
+  zstdSupport ? false,
 }:
 
 # WARN: configure silently disables ld.gold if it's unsupported, so we need to
@@ -146,6 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     perl
   ]
+  ++ lib.optionals zstdSupport [ pkg-config ]
   ++ lib.optionals buildPlatform.isDarwin [
     autoconf269
     automake
@@ -156,7 +161,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zlib
     gettext
-  ];
+  ]
+  ++ lib.optionals zstdSupport [ zstd ];
 
   inherit noSysDirs;
 
@@ -251,6 +257,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-gold${lib.optionalString enableGoldDefault "=default"}"
     "--enable-plugins"
   ]
+  ++ lib.optionals zstdSupport [ "--with-zstd" ]
   ++ (
     if enableShared then
       [
