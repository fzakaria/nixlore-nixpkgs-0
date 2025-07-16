From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/34] cyrus_sasl: remove explicit pruneLibtoolFiles
Date: Wed, 16 Jul 2025 20:24:51 +0000
Message-ID: <425903.patch.1a53bf533fd8@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/1a53bf533fd8ecf816c0717e21735fd90db142dc
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It dates to a00c862e97562b4fbc7024561a999d01a1feb1bf which predates adding the prune-libtool-files hook to the stdenv.
---
 pkgs/by-name/cy/cyrus_sasl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cy/cyrus_sasl/package.nix b/pkgs/by-name/cy/cyrus_sasl/package.nix
index 68d019ca2619..c1b74477e72a 100644
--- a/pkgs/by-name/cy/cyrus_sasl/package.nix
+++ b/pkgs/by-name/cy/cyrus_sasl/package.nix
@@ -14,7 +14,6 @@
   autoreconfHook,
   enableLdap ? false,
   buildPackages,
-  pruneLibtoolFiles,
   nixosTests,
 }:
 
@@ -50,10 +49,11 @@ stdenv.mkDerivation rec {
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
+
   nativeBuildInputs = [
     autoreconfHook
-    pruneLibtoolFiles
   ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+
   buildInputs =
     [
       openssl
