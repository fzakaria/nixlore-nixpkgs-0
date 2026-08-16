From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.slang-server.nvim: init at 2026-06-22
Date: Sun, 16 Aug 2026 16:24:06 +0000
Message-ID: <553368.patch.42715ae0698a@nixpkgs.nixlore.dev>
In-Reply-To: <553368@nixpkgs.nixlore.dev>
References: <553368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553368/commits/42715ae0698a9927eb732e56ffb58162a230aea9
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fmt
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  4 ++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 19 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ba6cbeaa6604..0077304f5b26 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -16338,6 +16338,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  slang-server-nvim = buildVimPlugin {
+    pname = "slang-server.nvim";
+    version = "0-unstable-2026-06-22";
+    src = fetchFromGitHub {
+      owner = "hudson-trading";
+      repo = "slang-server.nvim";
+      rev = "fedf769c407b4f36335f758d2c152ccae21a928b";
+      hash = "sha256-+Xb0tqhql3/yObLQ/yNtPfYTw9HEy2nWaQp+Or/YZ0Q=";
+    };
+    meta.homepage = "https://github.com/hudson-trading/slang-server.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   slimline-nvim = buildVimPlugin {
     pname = "slimline.nvim";
     version = "2.10.0";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 86830b444405..48af9ac2aa28 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -4153,6 +4153,10 @@ assertNoAdditions {
     };
   });
 
+  slang-server-nvim = super.slang-server-nvim.overrideAttrs {
+    dependencies = [ self.nui-nvim ];
+  };
+
   slimline-nvim = super.slimline-nvim.overrideAttrs {
     nvimSkipModules = [
       # Component modules read the user-supplied slimline.config at require time.
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 2272394c8bbe..baa3d5f34db3 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -1165,6 +1165,7 @@ https://github.com/folke/sidekick.nvim/,,
 https://github.com/AndrewRadev/sideways.vim/,,
 https://github.com/skim-rs/skim.vim/,,
 https://github.com/mopp/sky-color-clock.vim/,,
+https://github.com/hudson-trading/slang-server.nvim/,,
 https://github.com/sschleemilch/slimline.nvim/,,
 https://github.com/kovisoft/slimv/,,
 https://github.com/danielfalk/smart-open.nvim/,,
