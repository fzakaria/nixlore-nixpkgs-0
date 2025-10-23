From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] apple-sdk_26-test: set min version to macOS 26
Date: Thu, 23 Oct 2025 02:12:33 +0000
Message-ID: <454747.patch.fbc33babd6da@nixpkgs.nixlore.dev>
In-Reply-To: <454747@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747/commits/fbc33babd6daeab7b227ce2c6215600d2e08e0a3
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should continue to behave the same on macOS 26+, but on earlier
versions it should simply crash with missing symbol errors
---
 pkgs/by-name/ap/apple-sdk_26-test/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk_26-test/package.nix b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
index 8ab0f959eced..e177316c8dcd 100644
--- a/pkgs/by-name/ap/apple-sdk_26-test/package.nix
+++ b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
@@ -4,6 +4,7 @@
   meson,
   ninja,
   apple-sdk_26,
+  darwinMinVersionHook
 }:
 
 stdenv.mkDerivation {
@@ -18,6 +19,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     apple-sdk_26
+    (darwinMinVersionHook "26.0")
   ];
 
   meta.mainProgram = "apple-sdk_26-test";
