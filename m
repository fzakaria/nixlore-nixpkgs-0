From: "Ben C" <ben@bwc9876.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] owmods-cli: remove unused openssl
Date: Sun, 08 Nov 2026 19:24:27 +0000
Message-ID: <585063.patch.1c76d7188185@nixpkgs.nixlore.dev>
In-Reply-To: <585063@nixpkgs.nixlore.dev>
References: <585063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585063/commits/1c76d7188185ea60945ad0997eec32bc88d3c79a
X-GitHub-Login: Bwc9876
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ow/owmods-cli/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ow/owmods-cli/package.nix b/pkgs/by-name/ow/owmods-cli/package.nix
index 841aad1f6647..a9e05d8747ab 100644
--- a/pkgs/by-name/ow/owmods-cli/package.nix
+++ b/pkgs/by-name/ow/owmods-cli/package.nix
@@ -11,7 +11,6 @@
   makeWrapper,
   mono,
   wrapWithMono ? true,
-  openssl,
   aws-lc,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -37,9 +36,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
     aws-lc
     libsoup_3
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
-    openssl
   ];
 
   env = {
