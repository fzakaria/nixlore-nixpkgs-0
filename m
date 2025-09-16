From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apparmor-parser: reenable previously skipped tests on musl
Date: Tue, 16 Sep 2025 07:45:23 +0000
Message-ID: <443359.patch.267181267994@nixpkgs.nixlore.dev>
In-Reply-To: <443359@nixpkgs.nixlore.dev>
References: <443359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443359/commits/267181267994fd5d314a37a890b53a3a80adc475
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a0d02a121e1ccb63b7cd43dc14865f7ad596bc2)
---
 pkgs/by-name/ap/apparmor-parser/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/ap/apparmor-parser/package.nix b/pkgs/by-name/ap/apparmor-parser/package.nix
index aa21b93bf592..ce5379033b8b 100644
--- a/pkgs/by-name/ap/apparmor-parser/package.nix
+++ b/pkgs/by-name/ap/apparmor-parser/package.nix
@@ -60,12 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   checkTarget = "tests";
 
-  checkFlags = lib.optionals stdenv.hostPlatform.isMusl [
-    # equality tests are broken on musl due to different priority values
-    # https://gitlab.com/apparmor/apparmor/-/issues/513
-    "-o equality"
-  ];
-
   postCheck = "popd";
 
   doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
