From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portfolio_rs: fix build
Date: Sat, 14 Nov 2026 17:00:32 +0000
Message-ID: <588274.patch.baadf73e1cf3@nixpkgs.nixlore.dev>
In-Reply-To: <588274@nixpkgs.nixlore.dev>
References: <588274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588274/commits/baadf73e1cf3ca73740442249d8f132b399276a3
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #584347
Failing Hydra build: https://hydra.nixos.org/build/352645022
---
 pkgs/by-name/po/portfolio_rs/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/portfolio_rs/package.nix b/pkgs/by-name/po/portfolio_rs/package.nix
index 0c747f0a1ca7..62de447bc4de 100644
--- a/pkgs/by-name/po/portfolio_rs/package.nix
+++ b/pkgs/by-name/po/portfolio_rs/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,7 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-kypFlb+HclafS0ZATzDifbvPOEUMVCieEnKMgGfmlZk=";
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    aws-lc
+  ];
 
   # Skip network-dependent tests during build
   checkFlags = [
