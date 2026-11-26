From: "anb" <anb@dev.null>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/43] schemesh: 1.0.2 -> 1.0.3, enable use as a login shell
Date: Thu, 26 Nov 2026 08:15:08 +0000
Message-ID: <593487.patch.24b28f5ee115@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/24b28f5ee115d7f34346ed13f71a16f817a5fd02
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cosmos72/schemesh/compare/v1.0.2...v1.0.3
---
 pkgs/by-name/sc/schemesh/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/schemesh/package.nix b/pkgs/by-name/sc/schemesh/package.nix
index ba91aab0b732..29d2b168f854 100644
--- a/pkgs/by-name/sc/schemesh/package.nix
+++ b/pkgs/by-name/sc/schemesh/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "schemesh";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "cosmos72";
     repo = "schemesh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EeFj2//vqYFwiFxK1NSoK1t49i0i7W3MMWLr2Dk5oSk=";
+    hash = "sha256-n8XH/OPJciKb+hAj5MI60sZCy4mfZThK8ZnSJtH3xzk=";
   };
 
   preBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ];
 
+  passthru.shellPath = "/bin/schemesh";
+
   makeFlags = [ "prefix=$(out)" ];
 
   # Chez Scheme .so files are fasl (compiled Scheme) not ELF/Mach-O;
