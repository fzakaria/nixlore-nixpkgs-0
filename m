From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] apparmor-parser: reenable previously skipped tests on musl
Date: Fri, 12 Sep 2025 21:24:26 +0000
Message-ID: <442481.patch.6a0d02a121e1@nixpkgs.nixlore.dev>
In-Reply-To: <442481@nixpkgs.nixlore.dev>
References: <442481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442481/commits/6a0d02a121e1ccb63b7cd43dc14865f7ad596bc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
