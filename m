From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] scala-cli: install fish completions
Date: Fri, 14 Aug 2026 21:12:49 +0000
Message-ID: <552789.patch.113fbc453c1d@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/113fbc453c1d6aaf27f2e0c96408613b3515d28e
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The binary generates fish completions too, alongside the bash and zsh ones
already installed here; it accepts no other shell.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index 8b55e0d2dd84..0e2ddfcaa4e2 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -76,7 +76,8 @@ stdenv.mkDerivation (finalAttrs: {
 
       installShellCompletion --cmd scala-cli \
         --bash <(scala-cli completions bash) \
-        --zsh <(scala-cli completions zsh)
+        --zsh <(scala-cli completions zsh) \
+        --fish <(scala-cli completions fish)
     '';
 
   meta = {
