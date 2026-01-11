From: "eihqnh" <eihqnh@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openapi-tui: fix build with gcc 15
Date: Sun, 11 Jan 2026 05:29:06 +0000
Message-ID: <478931.patch.c8ccb5ef7a96@nixpkgs.nixlore.dev>
In-Reply-To: <478931@nixpkgs.nixlore.dev>
References: <478931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478931/commits/c8ccb5ef7a96c095c09a7b3bb9bb45856ec3d11f
X-GitHub-Login: eihqnh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-tui/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openapi-tui/package.nix b/pkgs/by-name/op/openapi-tui/package.nix
index 9b6b3047cfaa..b95ae2e1eace 100644
--- a/pkgs/by-name/op/openapi-tui/package.nix
+++ b/pkgs/by-name/op/openapi-tui/package.nix
@@ -3,6 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   pkg-config,
+  oniguruma,
   openssl,
 }:
 
@@ -19,10 +20,15 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-911ARjYvTNqLVVUWxATbtiKXOC9AqalFvDvp/qAef1Q=";
 
+  # Do not vendor Oniguruma
+  env.RUSTONIG_SYSTEM_LIBONIG = true;
   env.OPENSSL_NO_VENDOR = true;
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    openssl
+    oniguruma
+  ];
 
   meta = {
     description = "Terminal UI to list, browse and run APIs defined with openapi spec";
