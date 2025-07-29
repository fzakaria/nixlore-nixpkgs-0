From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-statuses: 0.4.0 -> 0.5.1
Date: Tue, 29 Jul 2025 10:58:22 +0000
Message-ID: <429319.patch.16e356cb23b1@nixpkgs.nixlore.dev>
In-Reply-To: <429319@nixpkgs.nixlore.dev>
References: <429319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429319/commits/16e356cb23b1f7cd0ad7e4bf5792dcfd366c1ea9
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/bircni/git-statuses/blob/0.5.1/CHANGELOG.md
---
 pkgs/by-name/gi/git-statuses/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-statuses/package.nix b/pkgs/by-name/gi/git-statuses/package.nix
index 07c0c8271411..36166268e368 100644
--- a/pkgs/by-name/gi/git-statuses/package.nix
+++ b/pkgs/by-name/gi/git-statuses/package.nix
@@ -4,22 +4,23 @@
   rustPlatform,
   pkg-config,
   openssl,
+  git,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-statuses";
-  version = "0.4.0";
+  version = "0.5.1";
 
   src = fetchFromGitHub {
     owner = "bircni";
     repo = "git-statuses";
     tag = finalAttrs.version;
-    hash = "sha256-e4g4tiewhN5acrkGN9Y5+WO+ihogiJXmT4PlhLtyWcs=";
+    hash = "sha256-nuWtW1NEECBqQ5uZKRqnvbjMUeYBg04j51zrHi/SDm0=";
   };
 
-  cargoHash = "sha256-IqlVwh80yTzVHWi5L+EQzt5SksK7SlBowZy46HnA+FI=";
+  cargoHash = "sha256-WAr5AkT4C14HupJHHZi209jtE8a9IUwOCw76cYu8Yjc=";
 
   # Needed to get openssl-sys to use pkg-config.
   env.OPENSSL_NO_VENDOR = 1;
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
   ];
   nativeInstallCheckInputs = [
+    git
     versionCheckHook
   ];
   doInstallCheck = true;
