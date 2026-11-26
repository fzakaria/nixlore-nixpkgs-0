From: "Venkat-Sundaraneedi" <venkat.subrahmanyam.34@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] surfpool: 1.7.0 -> 1.8.0
Date: Thu, 26 Nov 2026 21:17:55 +0000
Message-ID: <593851.patch.8a7e96ac8d4f@nixpkgs.nixlore.dev>
In-Reply-To: <593851@nixpkgs.nixlore.dev>
References: <593851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593851/commits/8a7e96ac8d4f0858ddd89d37c2a127af8867997d
X-GitHub-Login: 0xgsvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/solana-foundation/surfpool/compare/v1.7.0...v1.8.0
---
 pkgs/by-name/su/surfpool/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/su/surfpool/package.nix b/pkgs/by-name/su/surfpool/package.nix
index 716385e52b18..7e48a4034805 100644
--- a/pkgs/by-name/su/surfpool/package.nix
+++ b/pkgs/by-name/su/surfpool/package.nix
@@ -20,18 +20,18 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "surfpool-cli";
-  version = "1.7.0";
+  version = "1.8.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "solana-foundation";
     repo = "surfpool";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ka4AJtFRK4REz3q1k0kQCRrx5sVIPFmcZVwr1grfzfM=";
+    hash = "sha256-yBdNqHWsRiXBDAZRidNuP5permUeF75CJQ3N2i3qyeM=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-f3wU8AJ9gwCbrYPV4Qp5Rf/wk+ZyYhsDZeOyJ81R1yw=";
+  cargoHash = "sha256-vWOq22CB/p+e9odT4keO7paMEDrJSOxZnZp3nF9kdYI=";
 
   env = {
     RUSTFLAGS = "-Aunused";
@@ -47,6 +47,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
+  # The CLI integration tests spawn surfpool and bind loopback ports.
+  __darwinAllowLocalNetworking = true;
+
   doInstallCheck = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
