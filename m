From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/27] easytier: install nushell completions
Date: Mon, 19 Oct 2026 09:58:30 +0000
Message-ID: <575942.patch.529e5053364a@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/529e5053364a1cedc6dfcf0e9e37b71e51eda2d0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ea/easytier/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 246b3af4a245..35f67873e337 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -68,10 +68,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd easytier-cli \
       --bash <($out/bin/easytier-cli gen-autocomplete bash) \
       --fish <($out/bin/easytier-cli gen-autocomplete fish) \
+      --nushell <($out/bin/easytier-cli gen-autocomplete nu) \
       --zsh <($out/bin/easytier-cli gen-autocomplete zsh)
     installShellCompletion --cmd easytier-core \
       --bash <($out/bin/easytier-core --gen-autocomplete bash) \
       --fish <($out/bin/easytier-core --gen-autocomplete fish) \
+      --nushell <($out/bin/easytier-core --gen-autocomplete nu) \
       --zsh <($out/bin/easytier-core --gen-autocomplete zsh)
   '';
 
