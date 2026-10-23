From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nushellPlugins.{formats,polars}: remove upstreamed patch
Date: Fri, 23 Oct 2026 15:34:41 +0000
Message-ID: <577921.patch.69516b10c2b4@nixpkgs.nixlore.dev>
In-Reply-To: <577921@nixpkgs.nixlore.dev>
References: <577921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577921/commits/69516b10c2b494cdc38f8c7ebbe84e788dd311c3
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed patch that was introduced in https://github.com/NixOS/nixpkgs/pull/571876
as it has been fixed upstream
---
 pkgs/by-name/nu/nushell/plugins/formats/package.nix |  2 +-
 .../plugins/plugin-engine-default-features.patch    | 13 -------------
 pkgs/by-name/nu/nushell/plugins/polars/package.nix  |  2 +-
 3 files changed, 2 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch

diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index 56e11744aec8..c24f41b6b51e 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = nushell.patches or [ ] ++ [ ../plugin-engine-default-features.patch ];
+  patches = nushell.patches or [ ];
 
   meta = {
     description = "Formats plugin for Nushell";
diff --git a/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch b/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
deleted file mode 100644
index 7f57fa386376..000000000000
--- a/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/crates/nu-parser/Cargo.toml b/crates/nu-parser/Cargo.toml
-index c8bd13f3e0..d215f9887d 100644
---- a/crates/nu-parser/Cargo.toml
-+++ b/crates/nu-parser/Cargo.toml
-@@ -18,7 +18,7 @@
- [dependencies]
- nu-engine.workspace = true
- nu-path.workspace = true
--nu-plugin-engine = { workspace = true, optional = true }
-+nu-plugin-engine = { workspace = true, optional = true, default-features = true }
- nu-protocol.workspace = true
- nu-utils.workspace = true
- nu-experimental.workspace = true
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index 4c8df80e88ae..44af75beab61 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
 
-  patches = nushell.patches or [ ] ++ [ ../plugin-engine-default-features.patch ];
+  patches = nushell.patches or [ ];
 
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
