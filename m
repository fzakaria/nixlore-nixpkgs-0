From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] androidenv: make test suite version track repo.json hash
Date: Mon, 18 Aug 2025 06:04:17 +0000
Message-ID: <434651.patch.555c0ad6cc4d@nixpkgs.nixlore.dev>
In-Reply-To: <434651@nixpkgs.nixlore.dev>
References: <434651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434651/commits/555c0ad6cc4da0ac7583b397525030d1ce20b272
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should fix autoupdate not recognizing version changes.
---
 pkgs/development/mobile/androidenv/test-suite.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/mobile/androidenv/test-suite.nix b/pkgs/development/mobile/androidenv/test-suite.nix
index b4f4d06157bb..cc03d2fe3261 100644
--- a/pkgs/development/mobile/androidenv/test-suite.nix
+++ b/pkgs/development/mobile/androidenv/test-suite.nix
@@ -18,7 +18,7 @@ let
 in
 stdenv.mkDerivation {
   name = "androidenv-test-suite";
-  version = "1";
+  version = lib.substring 0 8 (builtins.hashFile "sha256" ./repo.json);
   buildInputs = lib.mapAttrsToList (name: value: value) all-tests;
 
   buildCommand = ''
