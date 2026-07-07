From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vimacs: drop
Date: Tue, 07 Jul 2026 17:25:44 +0000
Message-ID: <539336.patch.c47d38d8025a@nixpkgs.nixlore.dev>
In-Reply-To: <539336@nixpkgs.nixlore.dev>
References: <539336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539336/commits/c47d38d8025a4362115668e87d4fc667d4beae44
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md     |  2 ++
 pkgs/applications/editors/vim/vimacs.nix | 44 ------------------------
 pkgs/top-level/aliases.nix               |  1 +
 pkgs/top-level/all-packages.nix          |  2 --
 4 files changed, 3 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/applications/editors/vim/vimacs.nix

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 70c235970e54..3f68455b10b3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -75,6 +75,8 @@
 - `nim1` and respective aliases have been removed due to entering EOL; please migrate to `nim` or `nim-unwrapped` (nim 2).
 - `nim-2_0` & `nim-2_2` and respective aliases have been removed; please migrate to `nim` or `nim-unwrapped` (nim 2.2.10).
 
+- `vimacs` has been removed, as it has not been maintained in 10 years and was built for an old version of vim (6.0).
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
deleted file mode 100644
index 050f803fa0dd..000000000000
--- a/pkgs/applications/editors/vim/vimacs.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  config,
-  vim-full,
-  macvim,
-  vimPlugins,
-  useMacvim ? stdenv.hostPlatform.isDarwin && (config.vimacs.macvim or true),
-  vimacsExtraArgs ? "",
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "vimacs";
-  version = lib.getVersion finalAttrs.vimPackage;
-  vimPackage = if useMacvim then macvim else vim-full;
-
-  buildInputs = [
-    finalAttrs.vimPackage
-    vimPlugins.vimacs
-  ];
-
-  buildCommand = ''
-    mkdir -p "$out"/bin
-    cp "${vimPlugins.vimacs}"/bin/vim $out/bin/vimacs
-    substituteInPlace "$out"/bin/vimacs \
-      --replace '-vim}' '-@bin@/bin/vim}' \
-      --replace '-gvim}' '-@bin@/bin/vim -g}' \
-      --replace '--cmd "let g:VM_Enabled = 1"' \
-                '--cmd "let g:VM_Enabled = 1" --cmd "set rtp^=@rtp@" ${vimacsExtraArgs}' \
-      --replace @rtp@ ${vimPlugins.vimacs} \
-      --replace @bin@ ${finalAttrs.vimPackage}
-    for prog in vm gvm gvimacs vmdiff vimacsdiff
-    do
-      ln -s "$out"/bin/vimacs $out/bin/$prog
-    done
-  '';
-
-  meta = {
-    description = "Vim-Improved eMACS: Emacs emulation for Vim";
-    homepage = "http://algorithm.com.au/code/vimacs";
-    license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ millerjason ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e25946ed237c..7d548a42e626 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2323,6 +2323,7 @@ mapAliases {
   vieb = throw "'vieb' has been removed as it doesn't satisfy our security criteria for browsers."; # Added 2025-06-25
   ViennaRNA = throw "'ViennaRNA' has been renamed to/replaced by 'viennarna'"; # Converted to throw 2025-10-27
   vim_configurable = throw "'vim_configurable' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
+  vimacs = throw "'vimacs' has been removed due to lack of maintenance"; # Added 2026-07-07
   vimHugeX = throw "'vimHugeX' has been renamed to/replaced by 'vim-full'"; # Converted to throw 2025-10-27
   vimpc = throw "'vimpc' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   virt-manager-qt = throw "'virt-manager-qt' has been dropped as it depends on KDE Gear 5, and is unmaintained"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 075a6b9b2a72..11c19d5e10d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9625,8 +9625,6 @@ with pkgs;
         };
       });
 
-  vimacs = callPackage ../applications/editors/vim/vimacs.nix { };
-
   # this is a lower-level alternative to wrapNeovim conceived to handle
   # more usecases when wrapping neovim. The interface is being actively worked on
   # so expect breakage. use wrapNeovim instead if you want a stable alternative
