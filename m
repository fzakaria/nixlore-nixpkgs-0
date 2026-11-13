From: "Santiago Fraire Willemoes" <santiwilly@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] http-nu: fix build by using system libs
Date: Fri, 13 Nov 2026 12:01:15 +0000
Message-ID: <587634.patch.928d3a1ce7df@nixpkgs.nixlore.dev>
In-Reply-To: <587634@nixpkgs.nixlore.dev>
References: <587634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587634/commits/928d3a1ce7df61faf173ebdcc04b1695e3bc2b59
X-GitHub-Login: woile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/http-nu/package.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ht/http-nu/package.nix b/pkgs/by-name/ht/http-nu/package.nix
index bbdba14dcecc..8bb661a771dd 100644
--- a/pkgs/by-name/ht/http-nu/package.nix
+++ b/pkgs/by-name/ht/http-nu/package.nix
@@ -5,6 +5,10 @@
   stdenvNoCC,
   versionCheckHook,
   nix-update-script,
+  pkg-config,
+  libgit2,
+  oniguruma,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -20,10 +24,19 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-RkwvHB6IanfAoQVdeDqdRR+mvClj7KZufpy+kXGN/yE=";
 
-  nativeBuildInputs = lib.optionals stdenvNoCC.hostPlatform.isDarwin [
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ lib.optionals stdenvNoCC.hostPlatform.isDarwin [
     rustPlatform.bindgenHook
   ];
 
+  buildInputs = [
+    libgit2
+    oniguruma
+    sqlite
+  ];
+
   # Most tests require sandbox-incompatible operations:
   # - Integration tests (server_test, server_missing_host) require network and curl binary
   # - test_handler requires temporary filesystem writes
