From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] apple-sdk_26-test: fix by using apple-sdk_26
Date: Thu, 23 Oct 2025 02:12:32 +0000
Message-ID: <454747.patch.e2734c5d78e0@nixpkgs.nixlore.dev>
In-Reply-To: <454747@nixpkgs.nixlore.dev>
References: <454747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454747/commits/e2734c5d78e0a1b7efc0d4615cf312db29fe7623
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should now build in nixpkgs, with the same behavior as when using
the Xcode toolchain.
---
 pkgs/by-name/ap/apple-sdk_26-test/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ap/apple-sdk_26-test/package.nix b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
index dfb5aa59c7b8..8ab0f959eced 100644
--- a/pkgs/by-name/ap/apple-sdk_26-test/package.nix
+++ b/pkgs/by-name/ap/apple-sdk_26-test/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   meson,
   ninja,
+  apple-sdk_26,
 }:
 
 stdenv.mkDerivation {
@@ -15,5 +16,9 @@ stdenv.mkDerivation {
     ninja
   ];
 
+  buildInputs = [
+    apple-sdk_26
+  ];
+
   meta.mainProgram = "apple-sdk_26-test";
 }
