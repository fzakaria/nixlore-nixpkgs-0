From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xssearch: 0.2.0 -> 0.2.1
Date: Sat, 05 Dec 2026 01:51:59 +0000
Message-ID: <597756.patch.372545af1c9d@nixpkgs.nixlore.dev>
In-Reply-To: <597756@nixpkgs.nixlore.dev>
References: <597756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597756/commits/372545af1c9d06833f5a3757d4af22c23233ba58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/affolter-engineering/xssearch/releases/tag/0.2.1
---
 pkgs/by-name/xs/xssearch/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xs/xssearch/package.nix b/pkgs/by-name/xs/xssearch/package.nix
index f5f2686fa8ff..286f04ee5967 100644
--- a/pkgs/by-name/xs/xssearch/package.nix
+++ b/pkgs/by-name/xs/xssearch/package.nix
@@ -1,14 +1,16 @@
 {
   lib,
+  aws-lc,
   fetchFromGitHub,
   nix-update-script,
+  pkg-config,
   rustPlatform,
   versionCheckHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xssearch";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
 
@@ -16,10 +18,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "affolter-engineering";
     repo = "xssearch";
     tag = finalAttrs.version;
-    hash = "sha256-b0pS8iu6iIO1VwmHWp7yhZiP7ngbdrUz5PCz5NjHZTo=";
+    hash = "sha256-6chZYGDA52jfX2ppjx7Zgoe/HETEwddrWQCtPU+BM4w=";
   };
 
-  cargoHash = "sha256-uS4PJhBRUuvbRFafO7HSG7+b5cb8k0YDRWgy4Iz8JMU=";
+  cargoHash = "sha256-x7itvl6WLY2ePDMLHSS0ySW9zcSyy68UwRCHBrEDCPM=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ aws-lc ];
 
   nativeInstallCheckInputs = [ versionCheckHook ];
 
