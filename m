From: "elysia" <3302843873@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] concord-tui: fix native TLS root loading in Darwin checks
Date: Sat, 21 Nov 2026 00:43:59 +0000
Message-ID: <591101.patch.9b13db9ed880@nixpkgs.nixlore.dev>
In-Reply-To: <591101@nixpkgs.nixlore.dev>
References: <591101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591101/commits/9b13db9ed880cd3f78e9fdde6dd321638ee7bcb2
X-GitHub-Login: NikoPit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex, GPT-6
---
 pkgs/by-name/co/concord-tui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/concord-tui/package.nix b/pkgs/by-name/co/concord-tui/package.nix
index 2e26cdd9a500..b30decb2431d 100644
--- a/pkgs/by-name/co/concord-tui/package.nix
+++ b/pkgs/by-name/co/concord-tui/package.nix
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isx86_64 [ nasm ];
 
-  nativeCheckInputs = lib.optionals stdenv.hostPlatform.isLinux [ cacert ];
+  nativeCheckInputs = [ cacert ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     wrapProgram "$out/bin/concord" \
