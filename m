From: "L-Trump" <ltrump@163.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] easytier: fix fish shell completions
Date: Sun, 21 Sep 2025 11:50:25 +0000
Message-ID: <444942.patch.b9ca8f3718ec@nixpkgs.nixlore.dev>
In-Reply-To: <444942@nixpkgs.nixlore.dev>
References: <444942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444942/commits/b9ca8f3718ecd9386bc8b18558901b141657329a
X-GitHub-Login: L-Trump
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ea/easytier/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ea/easytier/package.nix b/pkgs/by-name/ea/easytier/package.nix
index 8d9da626e16d..8b7e32d5ef52 100644
--- a/pkgs/by-name/ea/easytier/package.nix
+++ b/pkgs/by-name/ea/easytier/package.nix
@@ -41,10 +41,14 @@ rustPlatform.buildRustPackage rec {
   buildFeatures = lib.optional stdenv.hostPlatform.isMips "mips" ++ lib.optional withQuic "quic";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
-    installShellCompletion --cmd easytier \
+    installShellCompletion --cmd easytier-cli \
       --bash <($out/bin/easytier-cli gen-autocomplete bash) \
       --fish <($out/bin/easytier-cli gen-autocomplete fish) \
       --zsh <($out/bin/easytier-cli gen-autocomplete zsh)
+    installShellCompletion --cmd easytier-core \
+      --bash <($out/bin/easytier-core --gen-autocomplete bash) \
+      --fish <($out/bin/easytier-core --gen-autocomplete fish) \
+      --zsh <($out/bin/easytier-core --gen-autocomplete zsh)
   '';
 
   doCheck = false; # tests failed due to heavy rely on network
