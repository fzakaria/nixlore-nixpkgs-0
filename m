From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crates-lsp: add riscv64-linux support
Date: Sun, 11 Oct 2026 20:46:14 +0000
Message-ID: <572957.patch.1d1a73fcb9dd@nixpkgs.nixlore.dev>
In-Reply-To: <572957@nixpkgs.nixlore.dev>
References: <572957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572957/commits/1d1a73fcb9dd2ddf0df7acd4517aed37141abd21
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crates-lsp/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/cr/crates-lsp/package.nix b/pkgs/by-name/cr/crates-lsp/package.nix
index fee204199ea1..74c7f30d0981 100644
--- a/pkgs/by-name/cr/crates-lsp/package.nix
+++ b/pkgs/by-name/cr/crates-lsp/package.nix
@@ -23,13 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Language Server implementation for Cargo.toml";
     homepage = "https://github.com/MathiasPius/crates-lsp";
     license = lib.licenses.mit;
-
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-      "x86_64-windows"
-    ];
+    platforms = lib.platforms.linux ++ lib.platforms.darwin ++ lib.platforms.windows;
     maintainers = with lib.maintainers; [ steveej ];
     mainProgram = "crates-lsp";
   };
