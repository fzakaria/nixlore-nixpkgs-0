From: "Logan Barnett" <logustus@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] dness: drop native-tls, use rustls
Date: Thu, 26 Mar 2026 20:55:33 +0000
Message-ID: <503851.patch.cb6bd1bec76b@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/cb6bd1bec76b6f1a098f1678df5d292e140118bb
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.6.0 switched to rustls-tls-webpki-roots upstream, so openssl and
pkg-config are no longer needed.

Co-Authored-By: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 pkgs/by-name/dn/dness/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
index b253b51d56c7..c193a0f7f67a 100644
--- a/pkgs/by-name/dn/dness/package.nix
+++ b/pkgs/by-name/dn/dness/package.nix
@@ -1,8 +1,6 @@
 {
   fetchFromGitHub,
   lib,
-  openssl,
-  pkg-config,
   rustPlatform,
   versionCheckHook,
   nix-update-script,
@@ -22,10 +20,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   doCheck = false; # Many tests require network access
 
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ openssl ];
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
