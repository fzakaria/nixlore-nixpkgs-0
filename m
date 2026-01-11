From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-tui: Fix formatting
Date: Sun, 11 Jan 2026 11:57:11 +0000
Message-ID: <479002.patch.3b3ad6414463@nixpkgs.nixlore.dev>
In-Reply-To: <479002@nixpkgs.nixlore.dev>
References: <479002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479002/commits/3b3ad6414463d17d621436cf0cc5c72775ffd929
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/op/openapi-tui/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
index b95ae2e1eace..f29dfa665c93 100644
--- a/pkgs/by-name/op/openapi-tui/package.nix
+++ b/pkgs/by-name/op/openapi-tui/package.nix
@@ -21,8 +21,10 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-911ARjYvTNqLVVUWxATbtiKXOC9AqalFvDvp/qAef1Q=";
 
   # Do not vendor Oniguruma
-  env.RUSTONIG_SYSTEM_LIBONIG = true;
-  env.OPENSSL_NO_VENDOR = true;
+  env = {
+    RUSTONIG_SYSTEM_LIBONIG = true;
+    OPENSSL_NO_VENDOR = true;
+  };
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
