From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] rust-synapse-compress-state: unbreak on darwin
Date: Wed, 02 Dec 2026 04:03:26 +0000
Message-ID: <596411.patch.8414c7be367b@nixpkgs.nixlore.dev>
In-Reply-To: <596411@nixpkgs.nixlore.dev>
References: <596411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596411/commits/8414c7be367bf76873ceed4de9122fd1f5d2a679
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/ru/rust-synapse-compress-state/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ru/rust-synapse-compress-state/package.nix b/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
index 16db85c4a15e..5f827ff16ffc 100644
--- a/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
+++ b/pkgs/by-name/ru/rust-synapse-compress-state/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   rustPlatform,
   python3,
   fetchFromGitHub,
@@ -40,7 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Tool to compress some state in a Synapse instance's database";
     homepage = "https://github.com/matrix-org/rust-synapse-compress-state";
     license = lib.licenses.asl20;
