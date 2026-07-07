From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.vimacs: drop
Date: Tue, 07 Jul 2026 17:25:45 +0000
Message-ID: <539336.patch.a4b564f556d0@nixpkgs.nixlore.dev>
In-Reply-To: <539336@nixpkgs.nixlore.dev>
References: <539336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539336/commits/a4b564f556d04e06787222c6dcb9ebc605fa0a0b
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/editors/vim/plugins/aliases.nix |  1 +
 .../editors/vim/plugins/generated.nix            | 14 --------------
 .../editors/vim/plugins/overrides.nix            | 16 ----------------
 .../editors/vim/plugins/vim-plugin-names         |  1 -
 4 files changed, 1 insertion(+), 31 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index a83a782436c7..423895d4e41b 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -74,6 +74,7 @@ mapAliases (
     typescript-nvim = throw "'vimPlugins.typescript-nvim' has been removed: upstream deleted repository"; # Added 2026-06-15
     vim-csharp = throw "'vimPlugins.vim-csharp' has been removed: repository deleted"; # Added 2026-05-12
     vim-sourcetrail = throw "'vimPlugins.vim-sourcetrail' has been removed: abandoned by upstream"; # Added 2022-08-14
+    vimacs = throw "'vimPlugins.vimacs' has been removed due to lack of maintenance"; # Added 2026-07-07
     # keep-sorted end
   }
   // deprecations
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index d1c14b6c16ab..debc4fcb89f7 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -25096,20 +25096,6 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
-  vimacs = buildVimPlugin {
-    pname = "vimacs";
-    version = "0.96-unstable-2016-03-24";
-    src = fetchFromGitHub {
-      owner = "andrep";
-      repo = "vimacs";
-      rev = "7b8e297722d55089f0f0535fe6422533c98112fb";
-      hash = "sha256-zgSKuwhuyoa67UlX4yX2JumjfHrx7Mlvg7Bv2i6TInU=";
-    };
-    meta.homepage = "https://github.com/andrep/vimacs/";
-    meta.license = unfree;
-    meta.hydraPlatforms = [ ];
-  };
-
   vimade = buildVimPlugin {
     pname = "vimade";
     version = "2.5.1-unstable-2026-05-17";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 802d976e1f8e..1164fd7c1dc1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -5819,22 +5819,6 @@ assertNoAdditions {
     };
   });
 
-  vimacs = super.vimacs.overrideAttrs (old: {
-    buildPhase = ''
-      substituteInPlace bin/vim \
-        --replace-fail '/usr/bin/vim' 'vim' \
-        --replace-fail '/usr/bin/gvim' 'gvim'
-      # remove unnecessary duplicated bin wrapper script
-      rm -r plugin/vimacs
-    '';
-    meta = old.meta // {
-      description = "Vim-Improved eMACS: Emacs emulation plugin for Vim";
-      homepage = "http://algorithm.com.au/code/vimacs";
-      license = lib.licenses.gpl2Plus;
-      maintainers = with lib.maintainers; [ millerjason ];
-    };
-  });
-
   vimade = super.vimade.overrideAttrs {
     checkInputs = with self; [
       # Optional providers
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 274969cc7c32..45eca79a28a3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1790,7 +1790,6 @@ https://github.com/marrub--/vim-zscript/,,
 https://github.com/dag/vim2hs/,,
 https://github.com/monkoose/vim9-stargate/,,
 https://github.com/dominikduda/vim_current_word/,,
-https://github.com/andrep/vimacs/,,
 https://github.com/TaDaa/vimade/,,
 https://github.com/jreybert/vimagit/,,
 https://github.com/gotcha/vimelette/,,
