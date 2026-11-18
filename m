From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rcp: Eval using the current stdenv, not another one
Date: Wed, 18 Nov 2026 21:27:43 +0000
Message-ID: <590079.patch.a23900446788@nixpkgs.nixlore.dev>
In-Reply-To: <590079@nixpkgs.nixlore.dev>
References: <590079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590079/commits/a23900446788301084704500abc3e318749b0ccc
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rc/rcp/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rc/rcp/package.nix b/pkgs/by-name/rc/rcp/package.nix
index ec32ef54184e..49bfd55ae515 100644
--- a/pkgs/by-name/rc/rcp/package.nix
+++ b/pkgs/by-name/rc/rcp/package.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  pkgsStatic,
   fetchFromGitHub,
+  stdenv,
+  rustPlatform,
   aws-lc,
   pkg-config,
 }:
-
-pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rcp";
   version = "0.42.0";
 
@@ -48,6 +48,6 @@ pkgsStatic.rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "rcp";
     maintainers = with lib.maintainers; [ wykurz ];
     # procfs only supports Linux and Android
-    broken = pkgsStatic.stdenv.hostPlatform.isDarwin;
+    broken = stdenv.hostPlatform.isStatic && stdenv.hostPlatform.isDarwin;
   };
 })
