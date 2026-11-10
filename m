From: "Haylin Moore" <me@haylinmoore.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sql-studio: fix build with system aws-lc and sqlite
Date: Tue, 10 Nov 2026 23:25:48 +0000
Message-ID: <586463.patch.a6e13ffce6d5@nixpkgs.nixlore.dev>
In-Reply-To: <586463@nixpkgs.nixlore.dev>
References: <586463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586463/commits/a6e13ffce6d5760593af9bf895c9715f8a747efd
X-GitHub-Login: haylinmoore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sql-studio/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sql-studio/package.nix b/pkgs/by-name/sq/sql-studio/package.nix
index 7013b91fbcd2..2770cfc07604 100644
--- a/pkgs/by-name/sq/sql-studio/package.nix
+++ b/pkgs/by-name/sq/sql-studio/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
+  aws-lc,
   rustPlatform,
   buildNpmPackage,
   fetchFromGitHub,
   pkg-config,
   openssl,
+  sqlite,
   nix-update-script,
 }:
 let
@@ -39,7 +41,11 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    openssl
+    sqlite
+  ];
 
   preBuild = ''
     cp -pr --reflink=auto -- ${ui} ui/dist
