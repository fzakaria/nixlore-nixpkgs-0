From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] sequoia-sop: write build assets to target dir
Date: Tue, 14 Jul 2026 02:26:22 +0000
Message-ID: <541664.patch.c0a8af02fba9@nixpkgs.nixlore.dev>
In-Reply-To: <541664@nixpkgs.nixlore.dev>
References: <541664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541664/commits/c0a8af02fba98cdc9dfb76ed38a2c4fe1da08730
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/se/sequoia-sop/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/se/sequoia-sop/package.nix b/pkgs/by-name/se/sequoia-sop/package.nix
index 7625477777f2..e9c95640b17e 100644
--- a/pkgs/by-name/se/sequoia-sop/package.nix
+++ b/pkgs/by-name/se/sequoia-sop/package.nix
@@ -35,15 +35,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = [ "cli" ];
 
-  env.ASSET_OUT_DIR = "/tmp/";
+  env.ASSET_OUT_DIR = "target";
 
   # Install manual pages
   postInstall = ''
-    installManPage /tmp/man-pages/*.*
+    installManPage ${finalAttrs.env.ASSET_OUT_DIR}/man-pages/*.*
     installShellCompletion --cmd sqop \
-      --bash /tmp/shell-completions/sqop.bash \
-      --fish /tmp/shell-completions/sqop.fish \
-      --zsh /tmp/shell-completions/_sqop
+      --bash ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sqop.bash \
+      --fish ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/sqop.fish \
+      --zsh ${finalAttrs.env.ASSET_OUT_DIR}/shell-completions/_sqop
     # Also elv and powershell are generated there
   '';
 
