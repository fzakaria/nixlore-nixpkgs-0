From: =?utf-8?q?C=C3=A9dric_Prezelin?= <cedric.prezelin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rtk: remove obsolete Rust 1.97 workaround
Date: Mon, 27 Jul 2026 18:32:17 +0000
Message-ID: <546378.patch.99738ed17a9f@nixpkgs.nixlore.dev>
In-Reply-To: <546378@nixpkgs.nixlore.dev>
References: <546378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546378/commits/99738ed17a9f6d8c2239a3457fc057a15d4717b3
X-GitHub-Login: Tenshock
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rt/rtk/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/rt/rtk/package.nix b/pkgs/by-name/rt/rtk/package.nix
index 17fb1ce5ae8c..7c3ca7f1d5ea 100644
--- a/pkgs/by-name/rt/rtk/package.nix
+++ b/pkgs/by-name/rt/rtk/package.nix
@@ -24,12 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-x+6bZZh0s3YPgav7S/4VrYxZBWAlX1BmvCFJHLmIjGM=";
 
-  # Rust 1.97's dead_code_pub_in_binary analysis exposes dead code in test builds.
-  # Fixed upstream on develop after 0.44.0:
-  # https://github.com/rtk-ai/rtk/commit/73b8cb3069297374a3de58552b9fe4aa2cda3a41
-  # TODO: Remove RUSTFLAGS when updating rtk to the next release.
-  env.RUSTFLAGS = "--cap-lints warn";
-
   nativeBuildInputs = [
     makeWrapper
     pkg-config
