From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnutls: fix cross compilation
Date: Wed, 25 Feb 2026 17:51:10 +0000
Message-ID: <494100.patch.8c1e0ad4d116@nixpkgs.nixlore.dev>
In-Reply-To: <494100@nixpkgs.nixlore.dev>
References: <494100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494100/commits/8c1e0ad4d1167614dfbc4148a935159265b756f0
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During doc generation, a program `errcodes` is built and linked with the
hostPlatform's C compiler and gnutls libraries, then ran during the
build. This obviously won't run on buildPlatform, so we skip doc
generation if we are cross compiling.
---
 pkgs/by-name/gn/gnutls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnutls/package.nix b/pkgs/by-name/gn/gnutls/package.nix
index f47370729a2e..0e0ed871df83 100644
--- a/pkgs/by-name/gn/gnutls/package.nix
+++ b/pkgs/by-name/gn/gnutls/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     "dev"
     "out"
   ]
-  ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+  ++ lib.optionals (!(stdenv.hostPlatform.isMinGW || stdenv.hostPlatform != stdenv.buildPlatform)) [
     "man"
     "devdoc"
   ];
@@ -135,7 +135,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       "--enable-ktls"
     ]
-    ++ lib.optionals (stdenv.hostPlatform.isMinGW) [
+    ++ lib.optionals (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform != stdenv.buildPlatform) [
       "--disable-doc"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && tpmSupport) [
