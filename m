From: "Joel Pepper" <pepper@bronze-deer.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobra-cli: fix generated zsh completion function
Date: Mon, 08 Sep 2025 13:27:09 +0000
Message-ID: <441206.patch.5e23831dc44d@nixpkgs.nixlore.dev>
In-Reply-To: <441206@nixpkgs.nixlore.dev>
References: <441206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441206/commits/5e23831dc44d7ea5e8db1482f17b3962ca77b6fd
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ironically, cobra-cli uses an old version of cobra, which generates
slightly incorrect zsh completion files. This commit adds a simple
substitute in place to bring the zsh completion file in line with
current cobra files, without needing to upgrade the cobra dependency
which might become a bigger refactor
---
 pkgs/by-name/co/cobra-cli/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/co/cobra-cli/package.nix b/pkgs/by-name/co/cobra-cli/package.nix
index 4d9c064288a9..3f5cea8df239 100644
--- a/pkgs/by-name/co/cobra-cli/package.nix
+++ b/pkgs/by-name/co/cobra-cli/package.nix
@@ -44,6 +44,12 @@ buildGoModule rec {
       --bash <($out/bin/cobra-cli completion bash) \
       --fish <($out/bin/cobra-cli completion fish) \
       --zsh <($out/bin/cobra-cli completion zsh) \
+
+    # Ironically, cobra-cli still uses old, slightly buggy completion code
+    # This will correct the #compdef tag and add separate compdef line
+    # allowing direct sourcing to also activate the completion
+    substituteInPlace "$out/share/zsh/site-functions/_cobra-cli" \
+      --replace-fail '#compdef _cobra-cli cobra-cli' "#compdef cobra-cli''\ncompdef _cobra-cli cobra-cli"
   '';
 
   meta = {
