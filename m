From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swim: fix build with system libs
Date: Sat, 07 Nov 2026 21:30:49 +0000
Message-ID: <584704.patch.d0e97836113a@nixpkgs.nixlore.dev>
In-Reply-To: <584704@nixpkgs.nixlore.dev>
References: <584704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584704/commits/d0e97836113a41db4d055084555a9f58e2ca8529
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sw/swim/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swim/package.nix b/pkgs/by-name/sw/swim/package.nix
index 1d8e5b61fa44..556bc5476440 100644
--- a/pkgs/by-name/sw/swim/package.nix
+++ b/pkgs/by-name/sw/swim/package.nix
@@ -5,6 +5,7 @@
   pkg-config,
   openssl,
   spade,
+  zstd,
   git,
 }:
 
@@ -25,6 +26,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+    zstd
   ];
 
   nativeCheckInputs = [
