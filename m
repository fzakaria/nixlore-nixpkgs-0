From: "VuiMuich" <vuimuich@quantentunnel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushell: 0.114.1 -> 0.115.0
Date: Mon, 17 Aug 2026 09:43:57 +0000
Message-ID: <553587.patch.24d2aad4b0a7@nixpkgs.nixlore.dev>
In-Reply-To: <553587@nixpkgs.nixlore.dev>
References: <553587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553587/commits/24d2aad4b0a7d40592f0d38d6d9ba6a3bd5b9c06
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/package.nix               | 15 ++++++++++++---
 .../by-name/nu/nushell/plugins/polars/package.nix |  4 +---
 .../nu/nushell/plugins/polars/update-ethnum.patch | 10 ----------
 3 files changed, 13 insertions(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/polars/update-ethnum.patch

diff --git a/pkgs/by-name/nu/nushell/package.nix b/pkgs/by-name/nu/nushell/package.nix
index 672a91666371..a798e0559e9a 100644
--- a/pkgs/by-name/nu/nushell/package.nix
+++ b/pkgs/by-name/nu/nushell/package.nix
@@ -25,16 +25,16 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # NOTE: when updating this to a new non-patch version, please also try to
   # update the plugins. Plugins only work if they are compiled for the same
   # major/minor version.
-  version = "0.114.1";
+  version = "0.115.0";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nushell";
     tag = finalAttrs.version;
-    hash = "sha256-EpcbOnEcu8llVNC9zGEo62dHIHUJnyRRxP4sV8kSUwY=";
+    hash = "sha256-9QzdbNP8S9TmW8MRUVqvVRAi6dxTP3T2WY3+wuypsck=";
   };
 
-  cargoHash = "sha256-KZSWYJpyeN1fTeBSpuJ5r4HKZZ8a9k5KVft9uKqOJIE=";
+  cargoHash = "sha256-Vby1x3/W1IUs73bFz/+AZpn4IepWScqrGp0tXlF6an4=";
 
   nativeBuildInputs = [
     pkg-config
@@ -68,6 +68,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
         "repl::test_config_path::test_default_config_path"
         "repl::test_config_path::test_xdg_config_bad"
         "repl::test_config_path::test_xdg_config_empty"
+
+        # https://github.com/nushell/nushell/pull/18716 added `| table` to these cases;
+        # the Nix build sandbox has no PTY, so nu-table's width detection panics on 0x0 width.
+        # Known upstream issue: https://github.com/nushell/nushell/issues/15328
+        "eval::eval_rendered_matches::case_3_literal_range"
+        "eval::eval_rendered_matches::case_4_literal_list"
+        "eval::eval_rendered_matches::case_5_literal_record"
+        "eval::eval_rendered_matches::case_6_literal_table"
+        "eval::eval_rendered_matches::case_8_call_spread"
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         "plugins::config::some"
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 4a9233117126..18c23ca6939d 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -12,9 +12,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "nu_plugin_polars";
   inherit (nushell) version src;
 
-  # https://github.com/nushell/nushell/commit/1139611e188d5fc2b0264b8b24d7d38da160f05b
-  cargoPatches = [ ./update-ethnum.patch ];
-  cargoHash = "sha256-Cpv58bqpx1o0Dz2AykqzFY+PQE/Updr5MusQflpEF74=";
+  cargoHash = "sha256-Vby1x3/W1IUs73bFz/+AZpn4IepWScqrGp0tXlF6an4=";
 
   nativeBuildInputs = [ pkg-config ] ++ lib.optionals stdenv.cc.isClang [ rustPlatform.bindgenHook ];
   buildInputs = [ openssl ];
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/update-ethnum.patch b/pkgs/by-name/nu/nushell/plugins/polars/update-ethnum.patch
deleted file mode 100644
index 9dd5dbc986bb..000000000000
--- a/pkgs/by-name/nu/nushell/plugins/polars/update-ethnum.patch
+++ /dev/null
@@ -1,10 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index dffde283d..61121dd60 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -2082 +2082 @@ name = "ethnum"
--version = "1.5.2"
-+version = "1.5.3"
-@@ -2084 +2084 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ca81e6b4777c89fd810c25a4be2b1bd93ea034fbe58e6a75216a34c6b82c539b"
-+checksum = "40404c3f5f511ec4da6fe866ddf6a717c309fdbb69fbbad7b0f3edab8f2e835f"
