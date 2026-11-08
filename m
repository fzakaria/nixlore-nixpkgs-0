From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fresh-editor: add missing oniguruma to fix build
Date: Sun, 08 Nov 2026 17:59:59 +0000
Message-ID: <585026.patch.4f283c65efdd@nixpkgs.nixlore.dev>
In-Reply-To: <585026@nixpkgs.nixlore.dev>
References: <585026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585026/commits/4f283c65efddd0ebae30755e6c4999aacd68d63e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to a830510299f64d60b826ae9050eaaff01d70ee60

Failed in Hydra: https://hydra.nixos.org/build/352581882
---
 pkgs/by-name/fr/fresh-editor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/fresh-editor/package.nix b/pkgs/by-name/fr/fresh-editor/package.nix
index ca6ad235715b..683d0d5e5058 100644
--- a/pkgs/by-name/fr/fresh-editor/package.nix
+++ b/pkgs/by-name/fr/fresh-editor/package.nix
@@ -6,6 +6,7 @@
   makeBinaryWrapper,
   pkg-config,
   openssl,
+  oniguruma,
   gitMinimal,
   python3,
   nix-update-script,
@@ -40,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    oniguruma
   ];
 
   preBuild = ''
