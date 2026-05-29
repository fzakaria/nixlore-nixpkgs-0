From: "neonvoidx" <me@neonvoid.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.eldritch-nvim: init at 0-unstable-2026-05-12
Date: Fri, 29 May 2026 12:57:46 +0000
Message-ID: <525562.patch.e9ec1bed3cbc@nixpkgs.nixlore.dev>
In-Reply-To: <525562@nixpkgs.nixlore.dev>
References: <525562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525562/commits/e9ec1bed3cbc3aa90a79ef9d17a3924ab2445702
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/eldritch-theme/eldritch.nvim
---
 maintainers/maintainer-list.nix                    |  6 ++++++
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  7 +++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 4 files changed, 28 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index baf912a567cf..9e88cfa3c165 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19427,6 +19427,12 @@
     name = "neo";
     email = "chojs990222@gmail.com";
   };
+  neonvoid = {
+    email = "me@neonvoid.dev";
+    github = "neonvoidx";
+    githubId = 25580051;
+    name = "neonvoid";
+  };
   neosimsim = {
     email = "me@abn.sh";
     github = "neosimsim";
diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2e853bc7db64..b28476267150 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5544,6 +5544,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  eldritch-nvim = buildVimPlugin {
+    pname = "eldritch.nvim";
+    version = "0-unstable-2026-05-12";
+    src = fetchFromGitHub {
+      owner = "eldritch-theme";
+      repo = "eldritch.nvim";
+      rev = "c9131a5a11f00a2f428f563a4eb2c4aeb680d963";
+      hash = "sha256-7gK3a2zwQqDgdfeIMfsSHyMIEa4oVBwDAKYHaFqyBFw=";
+    };
+    meta.homepage = "https://github.com/eldritch-theme/eldritch.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   elixir-tools-nvim = buildVimPlugin {
     pname = "elixir-tools.nvim";
     version = "0.18.0";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index eec5a4067b2b..829fb9c04bea 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1420,6 +1420,13 @@ assertNoAdditions {
     dependencies = [ self.nvim-lspconfig ];
   };
 
+  eldritch-nvim = super.eldritch-nvim.overrideAttrs (old: {
+    meta = old.meta // {
+      description = "A theme for the Ancient Ones! (NVIM)";
+      maintainers = with lib.maintainers; [ neonvoid ];
+    };
+  });
+
   elixir-tools-nvim = super.elixir-tools-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
     fixupPhase = ''
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 0b2840762620..f09f6a5ef4c7 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -394,6 +394,7 @@ https://github.com/folke/edgy.nvim/,,
 https://github.com/editorconfig/editorconfig-vim/,,
 https://github.com/gpanders/editorconfig.nvim/,,
 https://github.com/creativenull/efmls-configs-nvim/,,
+https://github.com/eldritch-theme/eldritch.nvim/,,
 https://github.com/elixir-tools/elixir-tools.nvim/,,
 https://github.com/elmcast/elm-vim/,,
 https://github.com/dmix/elvish.vim/,,
