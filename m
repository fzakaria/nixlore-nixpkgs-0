From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] codemark: Add option to disable AI stuff
Date: Sun, 19 Jul 2026 09:33:03 +0000
Message-ID: <543462.patch.e16d036abc35@nixpkgs.nixlore.dev>
In-Reply-To: <543462@nixpkgs.nixlore.dev>
References: <543462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543462/commits/e16d036abc35f8942bee1e95c716f4c747a96558
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting this to "true" as upstream defaults to true as well, although I
hate it.

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/co/codemark/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/codemark/package.nix b/pkgs/by-name/co/codemark/package.nix
index 06d2b6240dd9..08e45c66baef 100644
--- a/pkgs/by-name/co/codemark/package.nix
+++ b/pkgs/by-name/co/codemark/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
+  withAi ? true,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -17,6 +18,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-dROHNUF3qDsohMTTb/1pwHjjUslWfOBx82jOgefjPH8=";
 
+  buildNoDefaultFeatures = withAi;
+  buildFeatures = lib.optionals withAi [
+    "semantic"
+  ];
+
   # I was not able to disable the failing checks when packaging
   # Feel free to fix
   doCheck = false;
