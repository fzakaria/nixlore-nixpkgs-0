From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yazi-unwrapped: add shell completions for ya cli
Date: Wed, 10 Jun 2026 19:25:05 +0000
Message-ID: <530484.patch.850707eb5759@nixpkgs.nixlore.dev>
In-Reply-To: <530484@nixpkgs.nixlore.dev>
References: <530484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530484/commits/850707eb57599d07ccdf1a53899b27dd317293a5
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same as upstream commit https://github.com/sxyazi/yazi/commit/4086fbb16662aa5c13ddceb97fdcb21a91410dd8
---
 pkgs/by-name/ya/yazi-unwrapped/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ya/yazi-unwrapped/package.nix b/pkgs/by-name/ya/yazi-unwrapped/package.nix
index 0073eb002a96..a2b0a1ce6747 100644
--- a/pkgs/by-name/ya/yazi-unwrapped/package.nix
+++ b/pkgs/by-name/ya/yazi-unwrapped/package.nix
@@ -30,6 +30,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish    ./yazi-boot/completions/yazi.fish \
       --zsh     ./yazi-boot/completions/_yazi
 
+    installShellCompletion --cmd ya \
+      --nushell ./yazi-cli/completions/ya.nu \
+      --bash    ./yazi-cli/completions/ya.bash \
+      --fish    ./yazi-cli/completions/ya.fish \
+      --zsh     ./yazi-cli/completions/_ya
+
     installManPage ../${finalAttrs.passthru.srcs.man_src.name}/yazi{.1,-config.5}
 
     install -Dm444 assets/yazi.desktop -t $out/share/applications
