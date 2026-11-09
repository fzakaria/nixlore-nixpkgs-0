From: =?utf-8?q?=C3=89ric_Gillet?= <e+github1690@linuxw.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lighthouse: Add zstd buildInput
Date: Mon, 09 Nov 2026 22:00:19 +0000
Message-ID: <585729.patch.cbc32cd4408a@nixpkgs.nixlore.dev>
In-Reply-To: <585729@nixpkgs.nixlore.dev>
References: <585729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585729/commits/cbc32cd4408af8fd0fb2cd24fcdf2735cdaceb54
X-GitHub-Login: gileri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lighthouse/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/lighthouse/package.nix b/pkgs/by-name/li/lighthouse/package.nix
index 5699b77e4aab..7f94a6de5151 100644
--- a/pkgs/by-name/li/lighthouse/package.nix
+++ b/pkgs/by-name/li/lighthouse/package.nix
@@ -13,6 +13,7 @@
   sqlite,
   stdenv,
   testers,
+  zstd,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -51,6 +52,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     rust-jemalloc-sys
     sqlite
+    zstd
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     openssl
