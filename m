From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] radicle-httpd: use finalAttrs pattern
Date: Fri, 09 Jan 2026 10:05:47 +0000
Message-ID: <478349.patch.55b565dc9149@nixpkgs.nixlore.dev>
In-Reply-To: <478349@nixpkgs.nixlore.dev>
References: <478349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478349/commits/55b565dc914956dba52c1ea27beb8335c121e3fa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 258889fd5cea71f105880bd1017af810c522df7c)
---
 pkgs/by-name/ra/radicle-httpd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-httpd/package.nix b/pkgs/by-name/ra/radicle-httpd/package.nix
index 7ff24edcab0d..be2fe96de635 100644
--- a/pkgs/by-name/ra/radicle-httpd/package.nix
+++ b/pkgs/by-name/ra/radicle-httpd/package.nix
@@ -10,22 +10,24 @@
   stdenv,
   xdg-utils,
 }:
-rustPlatform.buildRustPackage rec {
+
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-httpd";
   version = "0.20.0";
-  env.RADICLE_VERSION = version;
+
+  env.RADICLE_VERSION = finalAttrs.version;
 
   # You must update the radicle-explorer source hash when changing this.
   src = fetchFromRadicle {
     seed = "seed.radicle.xyz";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
     node = "z6MkireRatUThvd3qzfKht1S44wpm4FEWSSa4PRMTSQZ3voM";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     sparseCheckout = [ "radicle-httpd" ];
     hash = "sha256-9rJH4ECqOJ9wnYxCbEFHXo3PlhbPdeOnF+Pf1MzX25c=";
   };
 
-  sourceRoot = "${src.name}/radicle-httpd";
+  sourceRoot = "${finalAttrs.src.name}/radicle-httpd";
 
   cargoHash = "sha256-1GWWtrSYzTXUAgjeWaxyOuDqTDuTMWleug8SmxTHXbI=";
 
@@ -79,4 +81,4 @@ rustPlatform.buildRustPackage rec {
     ];
     mainProgram = "radicle-httpd";
   };
-}
+})
