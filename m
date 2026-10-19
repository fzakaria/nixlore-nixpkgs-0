From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/27] ty: install nushell completions
Date: Mon, 19 Oct 2026 09:58:49 +0000
Message-ID: <575942.patch.7634e1655863@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/7634e1655863fac1ecfd2b06678662b408772722
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ty/ty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index e6028b5cbf66..a4329d87d7c0 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -99,6 +99,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd ty \
         --bash <(${emulator} $out/bin/ty generate-shell-completion bash) \
         --fish <(${emulator} $out/bin/ty generate-shell-completion fish) \
+        --nushell <(${emulator} $out/bin/ty generate-shell-completion nushell) \
         --zsh <(${emulator} $out/bin/ty generate-shell-completion zsh)
     ''
   );
