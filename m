From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix build on darwin
Date: Sun, 01 Mar 2026 16:23:57 +0000
Message-ID: <495545.patch.b0c90563d3f8@nixpkgs.nixlore.dev>
In-Reply-To: <495545@nixpkgs.nixlore.dev>
References: <495545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495545/commits/b0c90563d3f89a097b03379113c6155a1f885ed6
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index b73a869bd087..0802371ae660 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -193,7 +193,6 @@ goBuild (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     rm ml/backend/ggml/ggml_test.go
     rm ml/nn/pooling/pooling_test.go
-    rm model/models/qwen3next/checkpoints_test.go
   '';
 
   overrideModAttrs = (
