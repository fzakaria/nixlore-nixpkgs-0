From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: use --suffix for wasm-bindgen-cli PATH
Date: Tue, 27 Jan 2026 19:29:51 +0000
Message-ID: <484482.patch.ff3b44142a88@nixpkgs.nixlore.dev>
In-Reply-To: <484482@nixpkgs.nixlore.dev>
References: <484482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484482/commits/ff3b44142a88d36b029e2f375b14455933243dfb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ltrlg <ltrlg.wp@gmail.com>
(cherry picked from commit d8801066df319897d9c9fdc20b11a14af7a6b9be)
---
 pkgs/by-name/di/dioxus-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 4e6c1d5ac365..8bb791570628 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     wrapProgram $out/bin/dx \
-      --prefix PATH : ${lib.makeBinPath [ wasm-bindgen-cli_0_2_108 ]}
+      --suffix PATH : ${lib.makeBinPath [ wasm-bindgen-cli_0_2_108 ]}
   '';
 
   meta = {
