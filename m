From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matterjs-server: 1.4.0 -> 1.5.5
Date: Sun, 25 Oct 2026 19:12:17 +0000
Message-ID: <578943.patch.8ee418258b51@nixpkgs.nixlore.dev>
In-Reply-To: <578943@nixpkgs.nixlore.dev>
References: <578943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578943/commits/8ee418258b51c29011542c0388a3c9a3c668267d
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/matter-js/matterjs-server/blob/v1.5.5/CHANGELOG.md#155-2026-10-24
---
 pkgs/by-name/ma/matterjs-server/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/matterjs-server/package.nix b/pkgs/by-name/ma/matterjs-server/package.nix
index f6bcd73b35c5..427806a21ced 100644
--- a/pkgs/by-name/ma/matterjs-server/package.nix
+++ b/pkgs/by-name/ma/matterjs-server/package.nix
@@ -12,7 +12,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "matterjs-server";
-  version = "1.4.0";
+  version = "1.5.5";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -20,10 +20,10 @@ buildNpmPackage (finalAttrs: {
     owner = "matter-js";
     repo = "matterjs-server";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eJSDTg00H/G2pPdVC23HiLLjPA8n1vCpqpAZgtUXl78=";
+    hash = "sha256-A5TjsRVtIXzaFOYzy1kR0Rbdh41HqXmayM17Dg1c8eA=";
   };
 
-  npmDepsHash = "sha256-haKiheg/+f1rgC/narKRTk3nWZgl0GMlSOz0QqzVbUo=";
+  npmDepsHash = "sha256-zlVdqIiz0uo+n0iIBsH82nrRmH9nd51fwwUp5vn9bDA=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
@@ -32,7 +32,10 @@ buildNpmPackage (finalAttrs: {
 
   buildInputs = [ udev ];
 
-  env.CXXFLAGS = "-std=c++20";
+  env = {
+    CXXFLAGS = "-std=c++20";
+    PUPPETEER_SKIP_DOWNLOAD = "1";
+  };
 
   preBuild = "npm run version -- --apply";
 
