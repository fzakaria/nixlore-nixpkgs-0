From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/20] libpfm: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:25 +0000
Message-ID: <443874.patch.a6dd8dd1dd44@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/a6dd8dd1dd44da561a0c6f6c4a902b38bafe642e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libpfm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libpfm/package.nix b/pkgs/by-name/li/libpfm/package.nix
index b564b7ebebb4..aeced664f1e6 100644
--- a/pkgs/by-name/li/libpfm/package.nix
+++ b/pkgs/by-name/li/libpfm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   enableShared ? !stdenv.hostPlatform.isStatic,
-  windows,
+  windowsPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
   env.CONFIG_PFMLIB_SHARED = if enableShared then "y" else "n";
 
-  buildInputs = lib.optional stdenv.hostPlatform.isMinGW windows.libgnurx;
+  buildInputs = lib.optional stdenv.hostPlatform.isMinGW windowsPackages.libgnurx;
 
   meta = with lib; {
     description = "Helper library to program the performance monitoring events";
