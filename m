From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nushellPlugins.polars: `__structuredAttrs` & fix build
Date: Sat, 07 Nov 2026 23:26:55 +0000
Message-ID: <584739.patch.8c57f3de20ac@nixpkgs.nixlore.dev>
In-Reply-To: <584739@nixpkgs.nixlore.dev>
References: <584739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584739/commits/8c57f3de20ac232fd07fed39bbcd6b05adf9f490
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/polars/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 316db038fd16..9e1cdabd561d 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -2,7 +2,10 @@
   stdenv,
   lib,
   rustPlatform,
+  aws-lc,
+  libgit2,
   openssl,
+  zstd,
   nushell,
   pkg-config,
   nix-update-script,
@@ -17,8 +20,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cargoHash
     ;
 
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    aws-lc
+    libgit2
+    openssl
+    zstd
+  ];
 
   buildAndTestSubdir = "crates/nu_plugin_polars";
 
