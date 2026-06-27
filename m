From: "Zain Kergaye" <zain@zkergaye.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.neovim-session-manager: init at 0-unstable-2026-01-26
Date: Sat, 27 Jun 2026 19:11:48 +0000
Message-ID: <536100.patch.88ef80234b81@nixpkgs.nixlore.dev>
In-Reply-To: <536100@nixpkgs.nixlore.dev>
References: <536100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536100/commits/88ef80234b8137b8d14bb2dad887ee40096f7657
X-GitHub-Login: ZainKergaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/shatur/neovim-session-manager
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  6 ++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 21 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index e0d4bf9c60c4..e3c57c3d9957 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -11764,6 +11764,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  neovim-session-manager = buildVimPlugin {
+    pname = "neovim-session-manager";
+    version = "0-unstable-2026-01-26";
+    src = fetchFromGitHub {
+      owner = "shatur";
+      repo = "neovim-session-manager";
+      rev = "89d253a6c68af60b49570044591d5b8701866601";
+      hash = "sha256-d7lXPIy6qJDPvFk8twwkqKUWI205HfTqXMspnVRkng0=";
+    };
+    meta.homepage = "https://github.com/shatur/neovim-session-manager/";
+    meta.license = getLicenseFromSpdxId "GPL-3.0-only";
+    meta.hydraPlatforms = [ ];
+  };
+
   neovim-tips = buildVimPlugin {
     pname = "neovim-tips";
     version = "0.8.4";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index cf9135882aa8..88efdcacbe04 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3025,6 +3025,12 @@ assertNoAdditions {
     };
   });
 
+  neovim-session-manager = super.neovim-session-manager.overrideAttrs {
+    dependencies = with self; [
+      plenary-nvim
+    ];
+  };
+
   neovim-tips = super.neovim-tips.overrideAttrs {
     dependencies = [
       self.nui-nvim
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index d82da3ff21fb..6b3fbe378e93 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -838,6 +838,7 @@ https://github.com/Shatur/neovim-ayu/,,
 https://github.com/cloudhead/neovim-fuzzy/,,
 https://github.com/coffebar/neovim-project/,,
 https://github.com/jeffkreeftmeijer/neovim-sensible/,,
+https://github.com/shatur/neovim-session-manager/,,
 https://github.com/saxon1964/neovim-tips/,,
 https://github.com/trunk-io/neovim-trunk/,,
 https://github.com/Shougo/neoyank.vim/,,
