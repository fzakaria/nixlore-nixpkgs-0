From: "indium114" <indium114@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nushellPlugins.{formats, polars}: remove upstreamed patches
Date: Tue, 10 Nov 2026 14:31:56 +0000
Message-ID: <586153.patch.1eaa98d9fd35@nixpkgs.nixlore.dev>
In-Reply-To: <586153@nixpkgs.nixlore.dev>
References: <586153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586153/commits/1eaa98d9fd356fd12ef391964889cc3f452d144f
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/formats/package.nix |  2 --
 .../plugins/plugin-engine-default-features.patch    | 13 -------------
 pkgs/by-name/nu/nushell/plugins/polars/package.nix  |  2 --
 3 files changed, 17 deletions(-)
 delete mode 100644 pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch

diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index ba0bccc57d16..07e04d344465 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -24,8 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   meta = {
     description = "Formats plugin for Nushell";
     mainProgram = "nu_plugin_formats";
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
index 7afb69c471ab..3624b9753473 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -23,8 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   checkFlags = [ "--skip=dataframe::command::core::to_repr::test::test_examples" ];
 
-  patches = [ ../plugin-engine-default-features.patch ];
-
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
