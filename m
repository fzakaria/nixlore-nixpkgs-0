From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildVimPlugin: stop warning about vimPrefix
Date: Sun, 11 Oct 2026 21:42:12 +0000
Message-ID: <572980.patch.d9a8d60b89ec@nixpkgs.nixlore.dev>
In-Reply-To: <572980@nixpkgs.nixlore.dev>
References: <572980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572980/commits/d9a8d60b89ec905c5053a5d0f96a42fffda8b326
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

removed in 2024 and it actually has nasty side effects like overriding
version wont change name
---
 .../applications/editors/vim/plugins/utils/build-vim-plugin.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
index d79ceaadad6d..945ef9cb8493 100644
--- a/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/build-vim-plugin.nix
@@ -26,8 +26,6 @@
       drv = stdenv.mkDerivation (
         attrs
         // {
-          name = lib.warnIf (attrs ? vimprefix) "The 'vimprefix' is now hardcoded in toVimPlugin" name;
-
           __structuredAttrs = true;
           inherit
             unpackPhase
