From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spade: fix build with system libs
Date: Sat, 07 Nov 2026 19:59:54 +0000
Message-ID: <584665.patch.9fe4dfca61e0@nixpkgs.nixlore.dev>
In-Reply-To: <584665@nixpkgs.nixlore.dev>
References: <584665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584665/commits/9fe4dfca61e0eee13c166d0b28085cad22f13611
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/sp/spade/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sp/spade/package.nix b/pkgs/by-name/sp/spade/package.nix
index 1c5a5cd67404..619dab16411f 100644
--- a/pkgs/by-name/sp/spade/package.nix
+++ b/pkgs/by-name/sp/spade/package.nix
@@ -11,7 +11,9 @@
   pkg-config,
   openssl,
   python314,
+  rust-jemalloc-sys,
   swim,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -54,6 +56,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
+    rust-jemalloc-sys
+    zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     python314
