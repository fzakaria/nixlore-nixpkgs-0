From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] vimPlugins.codediff-nvim: rename from vscode-diff-nvim
Date: Tue, 13 Jan 2026 14:53:23 +0000
Message-ID: <479709.patch.8c95f0d91d8e@nixpkgs.nixlore.dev>
In-Reply-To: <479709@nixpkgs.nixlore.dev>
References: <479709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479709/commits/8c95f0d91d8ed637cb84f513d137bcfe437f2b44
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Horstman <khaneliman12@gmail.com>
---
 .../editors/vim/plugins/aliases.nix           |  1 +
 .../non-generated/codediff-nvim/default.nix   | 38 +++++++++++++++++++
 .../vscode-diff-nvim/default.nix              | 38 -------------------
 3 files changed, 39 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
 delete mode 100644 pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 1438014b4023..29a08524fedf 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -163,6 +163,7 @@ mapAliases (
     vimproc = vimproc-vim;
     vimshell = vimshell-vim;
     vinegar = vim-vinegar;
+    vscode-diff-nvim = codediff-nvim; # Added 2026-01-12
     watchdogs = vim-watchdogs;
     WebAPI = webapi-vim;
     wombat256 = wombat256-vim; # backwards compat, added 2015-7-8
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
new file mode 100644
index 000000000000..6433da6ef1e1
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/codediff-nvim/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  nix-update-script,
+  vimUtils,
+  vimPlugins,
+}:
+vimUtils.buildVimPlugin rec {
+  pname = "codediff.nvim";
+  version = "2.9.1";
+
+  src = fetchFromGitHub {
+    owner = "esmuellert";
+    repo = "codediff.nvim";
+    tag = "v${version}";
+    hash = "sha256-xIm3/Dxn77rRtUwaKE+3xed8Yyrfnte/aroRcgqiuXM=";
+  };
+
+  dependencies = [ vimPlugins.nui-nvim ];
+
+  nativeBuildInputs = [ cmake ];
+  dontUseCmakeConfigure = true;
+  buildPhase = ''
+    runHook preBuild
+    make
+    runHook postBuild
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VSCode-style side-by-side diff rendering with two-tier highlighting (line + character level)";
+    homepage = "https://github.com/esmuellert/vscode-diff.nvim/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
diff --git a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
deleted file mode 100644
index 0cfedc682a49..000000000000
--- a/pkgs/applications/editors/vim/plugins/non-generated/vscode-diff-nvim/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  cmake,
-  fetchFromGitHub,
-  nix-update-script,
-  vimUtils,
-  vimPlugins,
-}:
-vimUtils.buildVimPlugin rec {
-  pname = "vscode-diff.nvim";
-  version = "1.6.2";
-
-  src = fetchFromGitHub {
-    owner = "esmuellert";
-    repo = "vscode-diff.nvim";
-    tag = "v${version}";
-    hash = "sha256-FyfVmxX40hAk1ch1PWtNi3FszAKfDk7XKEpnZfBw4I4=";
-  };
-
-  dependencies = [ vimPlugins.nui-nvim ];
-
-  nativeBuildInputs = [ cmake ];
-  dontUseCmakeConfigure = true;
-  buildPhase = ''
-    runHook preBuild
-    make
-    runHook postBuild
-  '';
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "VSCode-style side-by-side diff rendering with two-tier highlighting (line + character level)";
-    homepage = "https://github.com/esmuellert/vscode-diff.nvim/";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-  };
-}
