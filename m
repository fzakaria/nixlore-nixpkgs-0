From: "lucasbclarke" <lucasbaileyclarke@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins: add blender-nvim, nui-components-nvim and nvim-dap-repl-highlights
Date: Thu, 10 Dec 2026 19:36:49 +0000
Message-ID: <600468.patch.91a72fd9aa90@nixpkgs.nixlore.dev>
In-Reply-To: <600468@nixpkgs.nixlore.dev>
References: <600468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600468/commits/91a72fd9aa90fc489d0fa93eeffb623defcde789
X-GitHub-Login: lucasbclarke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210193649.3dFt_CxhJ_icU6pyMWv5OiON--trISMP9whfwsMHGH0@z>

---
 .../editors/vim/plugins/generated.nix         | 42 +++++++++++++++++++
 .../editors/vim/plugins/overrides.nix         |  9 ++++
 .../editors/vim/plugins/vim-plugin-names      |  3 ++
 3 files changed, 54 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index ecc13e4ebf55..2e3907c212db 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -1819,6 +1819,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  blender-nvim = buildVimPlugin {
+    pname = "blender.nvim";
+    version = "0-unstable-2026-05-07";
+    src = fetchFromGitHub {
+      owner = "b0o";
+      repo = "blender.nvim";
+      rev = "7017462b01a286c3297d4119ac383f05adf3d1b6";
+      hash = "sha256-ifPYymKr9VSuQPpLmpt/1tbbDsmTP7N3RulNWL+mb+Q=";
+    };
+    meta.homepage = "https://github.com/b0o/blender.nvim/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   blink-calc = buildVimPlugin {
     pname = "blink-calc";
     version = "0-unstable-2026-06-22";
@@ -12535,6 +12549,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nui-components-nvim = buildVimPlugin {
+    pname = "nui-components.nvim";
+    version = "1.5.3";
+    src = fetchFromGitHub {
+      owner = "grapp-dev";
+      repo = "nui-components.nvim";
+      tag = "v1.5.3";
+      hash = "sha256-7XGgwjZdpVNNoZlbU00V3fyrTmpzP8/FGhmwew43ZIs=";
+    };
+    meta.homepage = "https://github.com/grapp-dev/nui-components.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   numb-nvim = buildVimPlugin {
     pname = "numb.nvim";
     version = "1.3.0";
@@ -12938,6 +12966,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  nvim-dap-repl-highlights = buildVimPlugin {
+    pname = "nvim-dap-repl-highlights";
+    version = "0-unstable-2025-10-07";
+    src = fetchFromGitHub {
+      owner = "LiadOz";
+      repo = "nvim-dap-repl-highlights";
+      rev = "f31deba47fe3ee6ff8d2f13d9dbd06b2d1ae06b5";
+      hash = "sha256-1QjmDy4v1AvNs5F4V8C3Lu7CVQH+uOV8gU855oz2IjY=";
+    };
+    meta.homepage = "https://github.com/LiadOz/nvim-dap-repl-highlights/";
+    meta.license = unfree;
+    meta.hydraPlatforms = [ ];
+  };
+
   nvim-dap-rr = buildVimPlugin {
     pname = "nvim-dap-rr";
     version = "0.1.1-unstable-2025-03-20";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a4e94b4471ee..d4579c927eb1 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -3347,6 +3347,15 @@ assertNoAdditions {
     };
   });
 
+  nvim-dap-repl-highlights = super.nvim-dap-repl-highlights.overrideAttrs (old: {
+    buildPhase = ''
+      runHook preBuild
+      mkdir -p parser
+      $CC -shared -fPIC -O2 -I src src/parser.c -o parser/dap_repl.so
+      runHook postBuild
+    '';
+  });
+
   nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
     dependencies = [ self.nvim-dap ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index ba8b8a4fac21..d9af09a8281d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -128,6 +128,7 @@ https://github.com/LunarVim/bigfile.nvim/,,
 https://github.com/metalelf0/black-metal-theme-neovim/,,
 https://github.com/FabijanZulj/blame.nvim/,,
 https://github.com/z4p5a9/blamer.nvim/,,
+https://github.com/b0o/blender.nvim/,,
 https://github.com/joelazar/blink-calc/,,
 https://github.com/Kaiser-Yang/blink-cmp-avante/,,
 https://github.com/disrupted/blink-cmp-conventional-commits/,,
@@ -893,6 +894,7 @@ https://github.com/alexvzyl/nordic.nvim/,,
 https://github.com/vigoux/notifier.nvim/,,
 https://github.com/yousefakbar/notmuch.nvim/,,
 https://github.com/jlesquembre/nterm.nvim/,,
+https://github.com/grapp-dev/nui-components.nvim/,,
 https://github.com/nacro90/numb.nvim/,,
 https://github.com/nvchad/nvchad/,,
 https://github.com/nvchad/ui/,,nvchad-ui
@@ -922,6 +924,7 @@ https://github.com/leoluz/nvim-dap-go/,,
 https://github.com/julianolf/nvim-dap-lldb/,,
 https://codeberg.org/mfussenegger/nvim-dap-python/,,
 https://github.com/rinx/nvim-dap-rego/,,
+https://github.com/LiadOz/nvim-dap-repl-highlights/,,
 https://github.com/jonboh/nvim-dap-rr/,,
 https://github.com/suketa/nvim-dap-ruby/,,
 https://github.com/rcarriga/nvim-dap-ui/,,
