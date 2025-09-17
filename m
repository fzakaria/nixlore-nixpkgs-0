From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] libssh2: windows -> windowsPackages
Date: Wed, 17 Sep 2025 21:40:26 +0000
Message-ID: <443874.patch.bc09cab0672e@nixpkgs.nixlore.dev>
In-Reply-To: <443874@nixpkgs.nixlore.dev>
References: <443874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443874/commits/bc09cab0672e9dcfcf1d014eb5604faecbc3995e
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libssh2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libssh2/package.nix b/pkgs/by-name/li/libssh2/package.nix
index 0239ca729c6a..9226d965d767 100644
--- a/pkgs/by-name/li/libssh2/package.nix
+++ b/pkgs/by-name/li/libssh2/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   openssl,
   zlib,
-  windows,
+  windowsPackages,
 
   # for passthru.tests
   aria2,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
 
   propagatedBuildInputs = [ openssl ]; # see Libs: in libssh2.pc
-  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windows.mingw_w64;
+  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW windowsPackages.mingw_w64;
 
   passthru.tests = {
     inherit
