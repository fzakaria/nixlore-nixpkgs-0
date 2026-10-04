From: "sia" <sia@nixos>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] vimPlugins.dadbod-grip-nvim: init at 3.11.0
Date: Sun, 04 Oct 2026 04:11:33 +0000
Message-ID: <570050.patch.5597008ea87b@nixpkgs.nixlore.dev>
In-Reply-To: <570050@nixpkgs.nixlore.dev>
References: <570050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570050/commits/5597008ea87b1e8ea94f863c5e4e872cf6db2ffc
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joryeugene/dadbod-grip.nvim

Assisted-by: Pi 0.86.1 (deepseek-flash)
---
 .../applications/editors/vim/plugins/generated.nix | 14 ++++++++++++++
 .../applications/editors/vim/plugins/overrides.nix |  9 +++++++++
 .../editors/vim/plugins/vim-plugin-names           |  1 +
 3 files changed, 24 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 31e2e68341db..24d88fd3e4f8 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -4450,6 +4450,20 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  dadbod-grip-nvim = buildVimPlugin {
+    pname = "dadbod-grip.nvim";
+    version = "3.11.0";
+    src = fetchFromGitHub {
+      owner = "joryeugene";
+      repo = "dadbod-grip.nvim";
+      tag = "v3.11.0";
+      hash = "sha256-iy3J41D1X0u7pTqSSgvBL5ATQeilon2VRDHFxzFAEqs=";
+    };
+    meta.homepage = "https://github.com/joryeugene/dadbod-grip.nvim/";
+    meta.license = getLicenseFromSpdxId "MIT";
+    meta.hydraPlatforms = [ ];
+  };
+
   dailies-nvim = buildVimPlugin {
     pname = "dailies.nvim";
     version = "0-unstable-2025-04-21";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 9dc038f7af46..d408eca5e25e 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1167,6 +1167,15 @@ assertNoAdditions {
     };
   });
 
+  dadbod-grip-nvim = super.dadbod-grip-nvim.overrideAttrs {
+    # Optional pickers: these adapters probe for telescope/snacks with pcall and
+    # fall back to the built-in picker when the dependency is absent.
+    checkInputs = with self; [
+      snacks-nvim
+      telescope-nvim
+    ];
+  };
+
   dailies-nvim = super.dailies-nvim.overrideAttrs {
     runtimeDeps = [
       dailies
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index b11557364843..f34a5d4a7177 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -316,6 +316,7 @@ https://github.com/gbprod/cutlass.nvim/,,
 https://github.com/scottmckendry/cyberdream.nvim/,,
 https://github.com/ghillb/cybu.nvim/,,
 https://github.com/d2lang/d2-vim/,,
+https://github.com/joryeugene/dadbod-grip.nvim/,,
 https://github.com/JachymPutta/dailies.nvim/,,
 https://github.com/Koalhack/darcubox-nvim/,,
 https://github.com/ptdewey/darkearth-nvim/,,
