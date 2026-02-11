From: "Michael Roitzsch" <reactorcontrol@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: fix build on darwin
Date: Wed, 11 Feb 2026 14:38:00 +0000
Message-ID: <489430.patch.c03b3f049bb2@nixpkgs.nixlore.dev>
In-Reply-To: <489430@nixpkgs.nixlore.dev>
References: <489430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489430/commits/c03b3f049bb29be7a8d479df76a9a9c2d07665d7
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

remove test that fails due to sendboxing
(the Metal compiler service cannot be invoked)
---
 pkgs/by-name/ol/ollama/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index f1f56848f645..6369f10dd48f 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -192,6 +192,7 @@ goBuild (finalAttrs: {
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     rm ml/backend/ggml/ggml_test.go
     rm ml/nn/pooling/pooling_test.go
+    rm model/models/qwen3next/checkpoints_test.go
   '';
 
   overrideModAttrs = (
