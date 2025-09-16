From: "circuit" <oxcl@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tldr: fix completion files for bash & zsh
Date: Tue, 16 Sep 2025 05:28:39 +0000
Message-ID: <443339.patch.6af380e5b413@nixpkgs.nixlore.dev>
In-Reply-To: <443339@nixpkgs.nixlore.dev>
References: <443339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443339/commits/6af380e5b413f0d0b4c77f06336a4cf9c42ea9b3
X-GitHub-Login: oxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tldr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tldr/package.nix b/pkgs/by-name/tl/tldr/package.nix
index ca3ec3a0db22..d3ca9c8cd38b 100644
--- a/pkgs/by-name/tl/tldr/package.nix
+++ b/pkgs/by-name/tl/tldr/package.nix
@@ -45,8 +45,8 @@ python3Packages.buildPythonApplication rec {
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd tldr \
-      --bash <($out/bin/tldr --print-completion bash) \
-      --zsh <($out/bin/tldr --print-completion zsh)
+      --bash <($out/bin/tldr --print-completion bash | sed -E "s#\"/nix/store/[^\"]+/bin/python[^\"]*\" -m tldr#\"$out/bin/tldr\"#g") \
+      --zsh <($out/bin/tldr --print-completion zsh | sed -E "s#\"/nix/store/[^\"]+/bin/python[^\"]*\" -m tldr#\"$out/bin/tldr\"#g") \
   '';
 
   meta = {
