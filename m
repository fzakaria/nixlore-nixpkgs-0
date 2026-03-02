From: "bileamScheuvens" <benedictbileam@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.vim-hypr-nav: init at 0-unstable-2023-11-29
Date: Mon, 02 Mar 2026 17:26:41 +0000
Message-ID: <495896.patch.e7e267b1028d@nixpkgs.nixlore.dev>
In-Reply-To: <495896@nixpkgs.nixlore.dev>
References: <495896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495896/commits/e7e267b1028db29cbda78ecdca1818d775c150d7
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/nuchs/vim-hypr-nav
---
 pkgs/applications/editors/vim/plugins/generated.nix | 13 +++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names            |  1 +
 3 files changed, 18 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index fdc93162aaf5..9a2e99d37e33 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -19247,6 +19247,19 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  vim-hypr-nav = buildVimPlugin {
+    pname = "vim-hypr-nav";
+    version = "0-unstable-2023-11-29";
+    src = fetchFromGitHub {
+      owner = "nuchs";
+      repo = "vim-hypr-nav";
+      rev = "6ab4865a7eb5aad35305298815a4563c9d48556a";
+      hash = "sha256-V4a9D3HpT1SZUrUc1XrC6SsrtKmIcFxdSVmq0Gwt/Ik=";
+    };
+    meta.homepage = "https://github.com/nuchs/vim-hypr-nav/";
+    meta.hydraPlatforms = [ ];
+  };
+
   vim-iced-coffee-script = buildVimPlugin {
     pname = "vim-iced-coffee-script";
     version = "0-unstable-2013-12-26";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 567be4336b8b..0c4cf196ed07 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4124,6 +4124,10 @@ assertNoAdditions {
     buildInputs = [ vim ];
   };
 
+  vim-hypr-nav = super.vim-hypr-nav.overrideAttrs {
+    runtimeDeps = [ jq ];
+  };
+
   vim-isort = super.vim-isort.overrideAttrs {
     postPatch = ''
       substituteInPlace autoload/vimisort.vim \
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 786aef23203e..a2d9cd63fe24 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1478,6 +1478,7 @@ https://github.com/vim-utils/vim-husk/,,
 https://github.com/hylang/vim-hy/,HEAD,
 https://github.com/w0ng/vim-hybrid/,,
 https://github.com/kristijanhusak/vim-hybrid-material/,,
+https://github.com/nuchs/vim-hypr-nav/,HEAD,
 https://github.com/noc7c9/vim-iced-coffee-script/,,
 https://github.com/RRethy/vim-illuminate/,,
 https://github.com/preservim/vim-indent-guides/,,
