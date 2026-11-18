From: =?utf-8?q?Cl=C3=A9mentine?= <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazyspotify: remove customKeyring override
Date: Wed, 18 Nov 2026 10:38:26 +0000
Message-ID: <589878.patch.d63c12b1689b@nixpkgs.nixlore.dev>
In-Reply-To: <589878@nixpkgs.nixlore.dev>
References: <589878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589878/commits/d63c12b1689bbf45062042fd008b296f8aad29e1
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lazyspotify/package.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index d54858dc84f3..60f59f6351ce 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   lib,
   versionCheckHook,
-  customKeyring ? null,
 }:
 buildGoModule (finalAttrs: {
   pname = "lazyspotify";
@@ -23,14 +22,6 @@ buildGoModule (finalAttrs: {
 
   subPackages = [ "cmd/lazyspotify" ];
 
-  # lets me use oo7 with /org/freedesktop/secrets/collection/Login
-  # unsure why its needed tbh but fails without
-  preBuild = lib.optionalString (customKeyring != null) ''
-    chmod -R u+w vendor/github.com/zalando/go-keyring
-    substituteInPlace vendor/github.com/zalando/go-keyring/secret_service/secret_service.go \
-      --replace-fail '/org/freedesktop/secrets/aliases/default' '${customKeyring}'
-  '';
-
   ldflags = [
     "-s"
     "-w"
