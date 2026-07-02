From: "Maraxi" <Maraxi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: generate latest shell completions
Date: Thu, 02 Jul 2026 23:12:58 +0000
Message-ID: <537973.patch.4276bb8c974d@nixpkgs.nixlore.dev>
In-Reply-To: <537973@nixpkgs.nixlore.dev>
References: <537973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537973/commits/4276bb8c974d723a897b94451d50d777d7ebf652
X-GitHub-Login: Maraxi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per documentation the shell completions provided in the source GitHub
might not be up-to-date.
https://dandavison.github.io/delta/tips-and-tricks/shell-completion.html
---
 pkgs/by-name/de/delta/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index e5ef35dec03f..44182f77bff7 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -44,7 +44,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     installShellCompletion --cmd delta \
-      etc/completion/completion.{bash,fish,zsh}
+      --bash <($out/bin/delta --generate-completion bash) \
+      --fish <($out/bin/delta --generate-completion zsh) \
+      --zsh <($out/bin/delta --generate-completion fish)
   '';
 
   # test_env_parsing_with_pager_set_to_bat sets environment variables,
