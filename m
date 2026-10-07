From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libetebase: use libsodium over vendored version
Date: Wed, 07 Oct 2026 00:44:33 +0000
Message-ID: <571118.patch.60d6c1090140@nixpkgs.nixlore.dev>
In-Reply-To: <571118@nixpkgs.nixlore.dev>
References: <571118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571118/commits/60d6c1090140b94de3ecc3dfe0927594965ac2e1
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/li/libetebase/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libetebase/package.nix b/pkgs/by-name/li/libetebase/package.nix
index 247ca10c3b7d..8ac432988762 100644
--- a/pkgs/by-name/li/libetebase/package.nix
+++ b/pkgs/by-name/li/libetebase/package.nix
@@ -2,6 +2,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  libsodium,
   openssl,
   lib,
   stdenv,
@@ -21,9 +22,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-ZLQFERi38+0SUxWaYAL4AepgVuAQKo9pxjcMkzA55BM=";
 
+  env.SODIUM_USE_PKG_CONFIG = true;
+
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libsodium
+    openssl
+  ];
 
   postInstall = ''
     install -d $out/lib/pkgconfig
