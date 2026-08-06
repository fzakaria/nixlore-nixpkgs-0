From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] veridian: mark as broken on Darwin
Date: Thu, 06 Aug 2026 06:05:10 +0000
Message-ID: <549755.patch.a3912276dd36@nixpkgs.nixlore.dev>
In-Reply-To: <549755@nixpkgs.nixlore.dev>
References: <549755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549755/commits/a3912276dd367e500ff11f723052669ba6d6850b
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

veridian does not build on Darwin, even with sv-lang building there now.

Co-authored-by: Nils Cremer <nils.crmr@gmail.com>
---
 pkgs/by-name/ve/veridian/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ve/veridian/package.nix b/pkgs/by-name/ve/veridian/package.nix
index 27735dbeaee0..cc2193b4d1f7 100644
--- a/pkgs/by-name/ve/veridian/package.nix
+++ b/pkgs/by-name/ve/veridian/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  stdenv,
 
   cmake,
   makeWrapper,
@@ -87,5 +88,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/vivekmalneedi/veridian";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.hakan-demirli ];
+    broken = stdenv.hostPlatform.isDarwin;
   };
 }
