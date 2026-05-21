From: "majinghe" <devops008@sina.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rustfs: configuration change
Date: Thu, 21 May 2026 11:40:53 +0000
Message-ID: <522627.patch.b311ef929bb1@nixpkgs.nixlore.dev>
In-Reply-To: <522627@nixpkgs.nixlore.dev>
References: <522627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522627/commits/b311ef929bb11a9dfe48f366b42131ab8b6aee39
X-GitHub-Login: majinghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustfs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 9190ad61bece..17212baefb70 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -9,14 +9,14 @@
   stdenv,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
   version = "1.0.0-beta.3";
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-9IVXAuXfFSNM+1CMfI4OsBLYjH9fcTdXsqtpjhz2Jm0=";
   };
 
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
 
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "A distributed object storage system written in Rust";
     homepage = "https://github.com/rustfs/rustfs";
     license = licenses.asl20;
