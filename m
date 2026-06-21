From: "Khushal Agrawal" <dev@khushal.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starpls: don't build xtask
Date: Sun, 21 Jun 2026 08:21:26 +0000
Message-ID: <533856.patch.e0dedcf0db86@nixpkgs.nixlore.dev>
In-Reply-To: <533856@nixpkgs.nixlore.dev>
References: <533856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533856/commits/e0dedcf0db8647bee4179d72a0451f5ab307c090
X-GitHub-Login: SK1PPR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The xtask build helper leaks into $out/bin. Restrict the build to the starpls crate so only the language server is produced.
---
 pkgs/by-name/st/starpls/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/st/starpls/package.nix b/pkgs/by-name/st/starpls/package.nix
index 0f115597fae8..ff3f456153a2 100644
--- a/pkgs/by-name/st/starpls/package.nix
+++ b/pkgs/by-name/st/starpls/package.nix
@@ -18,6 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-5xYfQRm7U7sEQiJEfjaLznoXUxHsxnLmIEA/OxTkjFg=";
 
+  # Only build the starpls language server, not the xtask build helper, which
+  # would otherwise leak into $out/bin.
+  cargoBuildFlags = [ "-p starpls" ];
+
   nativeBuildInputs = [
     protobuf
   ];
