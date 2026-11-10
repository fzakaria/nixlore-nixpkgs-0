From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seednaut: fix build with system sqlite and zstd
Date: Tue, 10 Nov 2026 20:03:57 +0000
Message-ID: <586352.patch.50c4587a9b50@nixpkgs.nixlore.dev>
In-Reply-To: <586352@nixpkgs.nixlore.dev>
References: <586352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586352/commits/50c4587a9b50fcac556af1aec545bce48ad900b5
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seednaut/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/se/seednaut/package.nix b/pkgs/by-name/se/seednaut/package.nix
index 983d2b654b98..81c78a870de7 100644
--- a/pkgs/by-name/se/seednaut/package.nix
+++ b/pkgs/by-name/se/seednaut/package.nix
@@ -2,6 +2,9 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  pkg-config,
+  sqlite,
+  zstd,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "seednaut";
@@ -16,6 +19,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-1GZ7ZoiGKEQGN2AQFcz/YXpcqg3iYLRSzl2GfTmGk8g=";
 
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    sqlite
+    zstd
+  ];
+
   __structuredAttrs = true;
 
   meta = {
