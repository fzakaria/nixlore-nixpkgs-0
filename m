From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxelar: 0.5.1 -> 0.7.0
Date: Sun, 22 Nov 2026 10:41:22 +0000
Message-ID: <591688.patch.17a123292280@nixpkgs.nixlore.dev>
In-Reply-To: <591688@nixpkgs.nixlore.dev>
References: <591688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591688/commits/17a12329228059a529b715b1d7eedf8ae20c0d1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/emanuele-em/proxelar/blob/refs/tags/v0.7.0/CHANGELOG.md
---
 pkgs/by-name/pr/proxelar/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/proxelar/package.nix b/pkgs/by-name/pr/proxelar/package.nix
index 7a5c71df849b..6d0be066863c 100644
--- a/pkgs/by-name/pr/proxelar/package.nix
+++ b/pkgs/by-name/pr/proxelar/package.nix
@@ -1,7 +1,10 @@
 {
   lib,
   aws-lc,
+  clang,
+  cmake,
   fetchFromGitHub,
+  gitMinimal,
   openssl,
   pkg-config,
   rustPlatform,
@@ -10,20 +13,26 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxelar";
-  version = "0.5.1";
+  version = "0.7.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "emanuele-em";
     repo = "proxelar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-62CWQYHbJm27QvA5EoBJzEqetMbSjr+WlPO9rIxlzmg=";
+    hash = "sha256-1XF5eoAGl5B6sX1j7nZs8vkfm+6vpn2ACOG/0scPkr0=";
   };
 
-  cargoHash = "sha256-HXguxLELbrzjLAF6E04r2PnZ7M8h09x0nJFC/0V6VY8=";
+  cargoHash = "sha256-KMEHI+ZchY9C1PF/AqBVbyUu2QkKf8QgJQ/g/RioSxA=";
 
-  __structuredAttrs = true;
-
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    clang
+    cmake
+    gitMinimal
+    pkg-config
+    rustPlatform.bindgenHook
+  ];
 
   buildInputs = [
     aws-lc
