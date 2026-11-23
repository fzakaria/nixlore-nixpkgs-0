From: "Winter M" <winter@antithesis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snouty: 0.10.0 -> 0.11.0
Date: Mon, 23 Nov 2026 19:49:25 +0000
Message-ID: <592232.patch.79533f90c650@nixpkgs.nixlore.dev>
In-Reply-To: <592232@nixpkgs.nixlore.dev>
References: <592232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592232/commits/79533f90c650a7bb60fe04d31c4401c6a97d5317
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/antithesishq/snouty/releases/tag/v0.11.0
---
 pkgs/by-name/sn/snouty/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sn/snouty/package.nix b/pkgs/by-name/sn/snouty/package.nix
index 09d7fdc8264b..a60797976d39 100644
--- a/pkgs/by-name/sn/snouty/package.nix
+++ b/pkgs/by-name/sn/snouty/package.nix
@@ -18,16 +18,23 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "snouty";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "antithesishq";
     repo = "snouty";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bW2B2LRan2amJxrNKjg6AGaNExSqaqmZWsFBu8g62yQ=";
+    hash = "sha256-Pz2a+xnssydcOngfpKOtJ+RKE4fPn/uBoiE7WqVh4jU=";
   };
 
-  cargoHash = "sha256-hfBMPhGK+pUqNXcLCLdIxQE2g1BFaYA6YgRjkGrPiEY=";
+  # Upstream bumps their `rust-version` to latest stable quicker than we can bump our own toolchain.
+  postPatch = ''
+    shopt -s globstar
+    sed -i '/rust\-version[\. ]/d' **/Cargo.toml
+    shopt -u globstar
+  '';
+
+  cargoHash = "sha256-TiLEtrN/tbPauP9QCXeqwUANDMMoE4kMcoCJlSgJJKs=";
 
   nativeBuildInputs = [
     installShellFiles
