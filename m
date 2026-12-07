From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rustls-libssl: use finalAttrs
Date: Mon, 07 Dec 2026 12:32:29 +0000
Message-ID: <598744.patch.0fdb01259996@nixpkgs.nixlore.dev>
In-Reply-To: <598744@nixpkgs.nixlore.dev>
References: <598744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598744/commits/0fdb0125999654c2db618c6fefdecef94d04f957
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustls-libssl/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ru/rustls-libssl/package.nix b/pkgs/by-name/ru/rustls-libssl/package.nix
index cce57629baef..0cf17ad5e9d0 100644
--- a/pkgs/by-name/ru/rustls-libssl/package.nix
+++ b/pkgs/by-name/ru/rustls-libssl/package.nix
@@ -10,18 +10,17 @@
 }:
 
 let
-  version = "0.2.1";
   target = stdenv.hostPlatform.rust.rustcTargetSpec;
   libExt = stdenv.hostPlatform.extensions.sharedLibrary;
 in
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustls-libssl";
-  inherit version;
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "rustls";
     repo = "rustls-openssl-compat";
-    rev = "v/${version}";
+    tag = "v/${finalAttrs.version}";
     hash = "sha256-/QSFrkFVSRBmpXHc80dJFnYwvVYceAFnoCtmAGtnmqo=";
   };
 
@@ -88,4 +87,4 @@ rustPlatform.buildRustPackage {
       cpu
     ];
   };
-}
+})
