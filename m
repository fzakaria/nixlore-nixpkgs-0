From: "FlameFlag" <github@flameflag.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtar: fix Darwin build by setting -std=gnu17
Date: Sun, 19 Apr 2026 10:11:39 +0000
Message-ID: <511340.patch.6cb55fa54960@nixpkgs.nixlore.dev>
In-Reply-To: <511340@nixpkgs.nixlore.dev>
References: <511340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511340/commits/6cb55fa54960626bf2df3eaed89227d67aecdbb5
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The autoconf update on staging-next forces Clang into C23 mode, which
rejects K&R-style function declarations in compat/basename.c

Pin to gnu17 to restore the previous default

Refs: https://github.com/NixOS/nixpkgs/issues/511329
---
 pkgs/by-name/li/libtar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libtar/package.nix b/pkgs/by-name/li/libtar/package.nix
index 3611ddf6ae6e..bf7792bbd9e9 100644
--- a/pkgs/by-name/li/libtar/package.nix
+++ b/pkgs/by-name/li/libtar/package.nix
@@ -49,6 +49,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  configureFlags = [ "CFLAGS=-std=gnu17" ];
+
   # libtar/Makefile.in hardcodes `INSTALL_PROGRAM = @INSTALL_PROGRAM@ -s`,
   # which runs bare `strip` during `make install`. This fails in cross builds
   # where only the prefixed strip (e.g. aarch64-unknown-linux-gnu-strip) is
