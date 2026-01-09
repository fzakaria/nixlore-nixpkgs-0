From: "Illia Bobyr" <illia.bobyr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audible-cli: Remove fish completion generation
Date: Fri, 09 Jan 2026 23:19:55 +0000
Message-ID: <478564.patch.7a475c0c7e52@nixpkgs.nixlore.dev>
In-Reply-To: <478564@nixpkgs.nixlore.dev>
References: <478564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478564/commits/7a475c0c7e52c255e81b22214ac2d429e96b1e49
X-GitHub-Login: illia-bobyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`audible-cli` does not produce a valid fish script when sourcing
`utils/code_completion/audible-complete-zsh-fish.sh`.  Produced zsh
script only produces syntax errors when sourced by fish.

See here: https://github.com/mkb79/audible-cli/issues/253

A newer release of `audible-cli` may include correct fish completion, at
which point, completion can be provided for fish as well.

See here: https://github.com/mkb79/audible-cli/pull/252
---
 pkgs/by-name/au/audible-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/au/audible-cli/package.nix b/pkgs/by-name/au/audible-cli/package.nix
index 94bb8c33473b..71c7bc210b82 100644
--- a/pkgs/by-name/au/audible-cli/package.nix
+++ b/pkgs/by-name/au/audible-cli/package.nix
@@ -50,7 +50,6 @@ python3Packages.buildPythonApplication rec {
   postInstall = ''
     installShellCompletion --cmd audible \
       --bash <(source utils/code_completion/audible-complete-bash.sh) \
-      --fish <(source utils/code_completion/audible-complete-zsh-fish.sh) \
       --zsh <(source utils/code_completion/audible-complete-zsh-fish.sh)
   '';
 
