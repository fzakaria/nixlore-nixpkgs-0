From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimUtils: throw on addRtp
Date: Sun, 11 Oct 2026 21:42:11 +0000
Message-ID: <572980.patch.d13750aa2517@nixpkgs.nixlore.dev>
In-Reply-To: <572980@nixpkgs.nixlore.dev>
References: <572980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572980/commits/d13750aa25177467ab8719a86cfd9162d15e235f
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we've been warning for years, let's throw in this release and remove on
next release.
---
 .../applications/editors/vim/plugins/utils/build-vim-plugin.nix | 2 +-
 pkgs/applications/editors/vim/plugins/utils/vim-utils.nix       | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index a9d023b6c491..d79ceaadad6d 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -6,7 +6,7 @@
 }:
 
 {
-  addRtp = drv: lib.warn "`addRtp` is deprecated, does nothing." drv;
+  addRtp = drv: lib.throw "`addRtp` has been removed.";
 
   buildVimPlugin =
     {
diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 7d5af312e476..5fcdc8f18f4d 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -114,7 +114,7 @@
 
     vim_with_plugins =
       let vim = vim-full;
-          inherit (vimUtil.override {inherit vim}) rtpPath addRtp buildVimPlugin vimHelpTags;
+          inherit (vimUtil.override {inherit vim}) rtpPath buildVimPlugin vimHelpTags;
           vimPlugins = [
             # the derivation list from the buffer created by nix#ExportPluginsForNix
             # don't set which will default to pkgs.vimPlugins
