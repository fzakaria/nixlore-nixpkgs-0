From: "kira" <67888720+koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nushellPlugins.{formats,polars}: add patch for failing tests
Date: Thu, 08 Oct 2026 21:13:28 +0000
Message-ID: <571876.patch.87e04e3ddc51@nixpkgs.nixlore.dev>
In-Reply-To: <571876@nixpkgs.nixlore.dev>
References: <571876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571876/commits/87e04e3ddc514fc43d960aba582ec71f088ba37b
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nushell/plugins/formats/package.nix |  2 ++
 .../plugins/plugin-engine-default-features.patch    | 13 +++++++++++++
 pkgs/by-name/nu/nushell/plugins/polars/package.nix  |  2 ++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch

diff --git a/pkgs/by-name/nu/nushell/plugins/formats/package.nix b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
index d008f8e9bb59..1802d7d09ee3 100644
--- a/pkgs/by-name/nu/nushell/plugins/formats/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/formats/package.nix
@@ -20,6 +20,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     extraArgs = [ "--version=skip" ];
   };
 
+  patches = [ ../plugin-engine-default-features.patch ];
+
   meta = {
     description = "Formats plugin for Nushell";
     mainProgram = "nu_plugin_formats";
diff --git a/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch b/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
new file mode 100644
index 000000000000..7f57fa386376
--- /dev/null
+++ b/pkgs/by-name/nu/nushell/plugins/plugin-engine-default-features.patch
@@ -0,0 +1,13 @@
+diff --git a/crates/nu-parser/Cargo.toml b/crates/nu-parser/Cargo.toml
+index c8bd13f3e0..d215f9887d 100644
+--- a/crates/nu-parser/Cargo.toml
++++ b/crates/nu-parser/Cargo.toml
+@@ -18,7 +18,7 @@
+ [dependencies]
+ nu-engine.workspace = true
+ nu-path.workspace = true
+-nu-plugin-engine = { workspace = true, optional = true }
++nu-plugin-engine = { workspace = true, optional = true, default-features = true }
+ nu-protocol.workspace = true
+ nu-utils.workspace = true
+ nu-experimental.workspace = true
diff --git a/pkgs/by-name/nu/nushell/plugins/polars/package.nix b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
index bfd1aeba1821..c7debb34f416 100644
--- a/pkgs/by-name/nu/nushell/plugins/polars/package.nix
+++ b/pkgs/by-name/nu/nushell/plugins/polars/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=dataframe::command::core::to_repr::test::test_examples"
   ];
 
+  patches = [ ../plugin-engine-default-features.patch ];
+
   passthru.updateScript = nix-update-script {
     # Skip the version check and only check the hash because we inherit version from nushell.
     extraArgs = [ "--version=skip" ];
