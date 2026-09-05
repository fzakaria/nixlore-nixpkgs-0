From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.avante-nvim: install avante executable
Date: Sat, 05 Sep 2026 19:02:29 +0000
Message-ID: <560296.patch.eb53446b1726@nixpkgs.nixlore.dev>
In-Reply-To: <560296@nixpkgs.nixlore.dev>
References: <560296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560296/commits/eb53446b17263139e63e24970ef2b20163ab84c7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+ fixed url
---
 .../editors/vim/plugins/non-generated/avante-nvim/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
index 3255fcc17407..7ee0a16efbe4 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
@@ -72,6 +72,8 @@ vimUtils.buildVimPlugin {
       cp ${avante-nvim-lib}/lib/libavante_templates${ext} $out/lua/avante_templates${ext}
       cp ${avante-nvim-lib}/lib/libavante_tokenizers${ext} $out/lua/avante_tokenizers${ext}
       cp ${avante-nvim-lib}/lib/libavante_html2md${ext} $out/lua/avante_html2md${ext}
+
+      install -D contrib/avante $out/bin/avante
     '';
 
   passthru = {
@@ -94,7 +96,7 @@ vimUtils.buildVimPlugin {
 
   meta = {
     description = "Neovim plugin designed to emulate the behaviour of the Cursor AI IDE";
-    homepage = "https://github.com/yetone/avante.nvim";
+    homepage = "https://github.com/avante-corp/avante.nvim";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       ttrei
