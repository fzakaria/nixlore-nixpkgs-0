From: "kyehn" <228304369+kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ytermusic: 0.1.0 -> 0.1.5
Date: Wed, 25 Mar 2026 10:54:58 +0000
Message-ID: <503328.patch.45677415e39b@nixpkgs.nixlore.dev>
In-Reply-To: <503328@nixpkgs.nixlore.dev>
References: <503328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503328/commits/45677415e39b231d32867df43ef343f900af4261
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ccgauche/ytermusic/releases/tag/beta-0.1.5
---
 pkgs/by-name/yt/ytermusic/package.nix      | 26 ++++++++----
 pkgs/by-name/yt/ytermusic/time-crate.patch | 48 ----------------------
 2 files changed, 17 insertions(+), 57 deletions(-)
 delete mode 100644 pkgs/by-name/yt/ytermusic/time-crate.patch

diff --git a/pkgs/by-name/yt/ytermusic/package.nix b/pkgs/by-name/yt/ytermusic/package.nix
index 8897f7912ad4..99725c45c0bf 100644
--- a/pkgs/by-name/yt/ytermusic/package.nix
+++ b/pkgs/by-name/yt/ytermusic/package.nix
@@ -5,32 +5,35 @@
   lib,
   openssl,
   pkg-config,
+  gitMinimal,
   rustPlatform,
+  writeShellScript,
+  curl,
+  jq,
+  gnused,
+  nix-update,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ytermusic";
-  version = "0.1.0";
+  version = "0.1.5";
 
   src = fetchFromGitHub {
     owner = "ccgauche";
     repo = "ytermusic";
     tag = "beta-${finalAttrs.version}";
-    hash = "sha256-nu/vedQNs5TgCG1v5qwwDTnFTyXCS2KnLVrnEhCtzCs=";
+    hash = "sha256-eZoh3eZL9x5ni5eSHwatCinGcBqFRd0GOBSz+9CjvhE=";
   };
 
-  cargoPatches = [
-    # Fix compilation with Rust 1.80 (https://github.com/NixOS/nixpkgs/issues/332957)
-    ./time-crate.patch
-  ];
-
-  cargoHash = "sha256-5KbqX8HU7s5ZLoCVUmZhvrliAl3wXV4/nMEI5tq2piU=";
+  cargoHash = "sha256-GyFny1V7Cl/ktKvyNbdWyX90m3P/bZ5/tZz7uZISV+s=";
 
-  doCheck = true;
+  # need network
+  doCheck = false;
 
   cargoBuildType = "release";
 
   nativeBuildInputs = [
+    gitMinimal
     pkg-config
   ];
 
@@ -40,6 +43,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
   ];
 
+  passthru.updateScript = writeShellScript "update-script" ''
+    latestVersion=$(${lib.getExe curl} ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} --fail --silent https://api.github.com/repos/ccgauche/ytermusic/tags | ${lib.getExe jq} --raw-output '.[0].name' | ${lib.getExe gnused} -E 's/beta-//')
+    ${lib.getExe nix-update} $UPDATE_NIX_ATTR_PATH --version $latestVersion
+  '';
+
   meta = {
     description = "TUI based Youtube Music Player that aims to be as fast and simple as possible";
     homepage = "https://github.com/ccgauche/ytermusic";
diff --git a/pkgs/by-name/yt/ytermusic/time-crate.patch b/pkgs/by-name/yt/ytermusic/time-crate.patch
deleted file mode 100644
index b984d7843416..000000000000
--- a/pkgs/by-name/yt/ytermusic/time-crate.patch
+++ /dev/null
@@ -1,48 +0,0 @@
-diff --git a/Cargo.lock b/Cargo.lock
-index 1fbd706..6578477 100644
---- a/Cargo.lock
-+++ b/Cargo.lock
-@@ -884,9 +884,9 @@ dependencies = [
- 
- [[package]]
- name = "deranged"
--version = "0.3.11"
-+version = "0.4.0"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "b42b6fa04a440b495c8b04d0e71b707c585f83cb9cb28cf8cd0d976c315e31b4"
-+checksum = "9c9e6a11ca8224451684bc0d7d5a7adbf8f2fd6887261a1cfc3c0432f9d4068e"
- dependencies = [
-  "powerfmt",
- ]
-@@ -3710,9 +3710,9 @@ dependencies = [
- 
- [[package]]
- name = "time"
--version = "0.3.34"
-+version = "0.3.41"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "c8248b6521bb14bc45b4067159b9b6ad792e2d6d754d6c41fb50e29fefe38749"
-+checksum = "8a7619e19bc266e0f9c5e6686659d394bc57973859340060a69221e57dbc0c40"
- dependencies = [
-  "deranged",
-  "itoa",
-@@ -3725,15 +3725,15 @@ dependencies = [
- 
- [[package]]
- name = "time-core"
--version = "0.1.2"
-+version = "0.1.4"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "ef927ca75afb808a4d64dd374f00a2adf8d0fcff8e7b184af886c3c87ec4a3f3"
-+checksum = "c9e9a38711f559d9e3ce1cdb06dd7c5b8ea546bc90052da6d06bb76da74bb07c"
- 
- [[package]]
- name = "time-macros"
--version = "0.2.17"
-+version = "0.2.22"
- source = "registry+https://github.com/rust-lang/crates.io-index"
--checksum = "7ba3a3ef41e6672a2f0f001392bb5dcd3ff0a9992d618ca761a11c3121547774"
-+checksum = "3526739392ec93fd8b359c8e98514cb3e8e021beb4e5f597b00a0221f8ed8a49"
- dependencies = [
-  "num-conv",
-  "time-core",
