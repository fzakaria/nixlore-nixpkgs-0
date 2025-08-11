From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsp-ai: don't build xtask
Date: Mon, 11 Aug 2025 14:20:46 +0000
Message-ID: <432823.patch.cd0a115755e1@nixpkgs.nixlore.dev>
In-Reply-To: <432823@nixpkgs.nixlore.dev>
References: <432823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432823/commits/cd0a115755e1d548a6fb67eb22e488d4af2843db
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsp-ai/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ls/lsp-ai/package.nix b/pkgs/by-name/ls/lsp-ai/package.nix
index 8f7cb0adab8e..bf701de5f5fa 100644
--- a/pkgs/by-name/ls/lsp-ai/package.nix
+++ b/pkgs/by-name/ls/lsp-ai/package.nix
@@ -60,6 +60,8 @@ rustPlatform.buildRustPackage rec {
     zlib
   ];
 
+  cargoBuildFlags = [ "-p lsp-ai" ];
+
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
   };
