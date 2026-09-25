From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins: add missing `meta` attributes
Date: Fri, 25 Sep 2026 12:34:33 +0000
Message-ID: <566836.patch.26bb71692094@nixpkgs.nixlore.dev>
In-Reply-To: <566836@nixpkgs.nixlore.dev>
References: <566836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566836/commits/26bb7169209426c5f5ae8def2ee22e44c850fe0a
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/non-generated/blink-cmp/default.nix   |  1 +
 .../vim/plugins/non-generated/hurl/default.nix        | 10 ++++++++++
 .../vim/plugins/non-generated/nvim-dbee/default.nix   |  1 +
 .../vim/plugins/non-generated/skim/default.nix        | 10 ++++++++++
 .../plugins/non-generated/taskwarrior2/default.nix    | 10 ++++++++++
 .../plugins/non-generated/taskwarrior3/default.nix    | 11 +++++++++++
 6 files changed, 43 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
index cfd5c4f3bb1c..e2a9565be937 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/blink-cmp/default.nix
@@ -56,6 +56,7 @@ vimUtils.buildVimPlugin {
     description = "Performant, batteries-included completion plugin for Neovim";
     homepage = "https://github.com/saghen/blink.cmp";
     changelog = "https://github.com/Saghen/blink.cmp/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       balssh
       redxtech
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/hurl/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/hurl/default.nix
index 7bb376ea1f18..cab16dbdcfef 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/hurl/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/hurl/default.nix
@@ -8,4 +8,14 @@ vimUtils.buildVimPlugin {
 
   # https://hurl.dev/
   src = "${hurl.src}/contrib/vim";
+
+  meta = {
+    inherit (hurl.meta)
+      description
+      homepage
+      changelog
+      maintainers
+      license
+      ;
+  };
 }
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
index d7d193647686..7898d03ee620 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nvim-dbee/default.nix
@@ -65,6 +65,7 @@ vimUtils.buildVimPlugin {
     description = "Interactive database client for neovim";
     homepage = "https://github.com/kndndrj/nvim-dbee";
     changelog = "https://github.com/kndndrj/nvim-dbee/releases/tag/v${version}";
+    license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ PerchunPak ];
   };
 }
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/skim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/skim/default.nix
index 5fb2fcc5af57..cc6da58323d1 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/skim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/skim/default.nix
@@ -6,4 +6,14 @@ vimUtils.buildVimPlugin {
   pname = "skim";
   inherit (skim) version;
   src = skim.vim;
+
+  meta = {
+    inherit (skim.meta)
+      description
+      homepage
+      changelog
+      license
+      maintainers
+      ;
+  };
 }
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior2/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior2/default.nix
index 0c9deecec1c0..51a017c9dca1 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior2/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior2/default.nix
@@ -5,4 +5,14 @@
 vimUtils.buildVimPlugin {
   inherit (taskwarrior2) version pname;
   src = "${taskwarrior2.src}/scripts/vim";
+
+  meta = {
+    inherit (taskwarrior2.meta)
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
 }
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior3/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior3/default.nix
index 0abec7239e73..e48cd811685c 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior3/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/taskwarrior3/default.nix
@@ -5,4 +5,15 @@
 vimUtils.buildVimPlugin {
   inherit (taskwarrior3) version pname;
   src = "${taskwarrior3.src}/scripts/vim";
+
+  meta = {
+    inherit (taskwarrior3.meta)
+      changelog
+      description
+      homepage
+      license
+      maintainers
+      platforms
+      ;
+  };
 }
