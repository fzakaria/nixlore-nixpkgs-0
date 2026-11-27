From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.mcphub-nvim: provide mcp-hub executable
Date: Fri, 27 Nov 2026 16:05:15 +0000
Message-ID: <594244.patch.a679e8e8db59@nixpkgs.nixlore.dev>
In-Reply-To: <594244@nixpkgs.nixlore.dev>
References: <594244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594244/commits/a679e8e8db5978027955b4caf64771f399bd79c8
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

else plugin fails and is unusable

Was introduced in
https://github.com/NixOS/nixpkgs/pull/488779/

but I doubt gaetan or I use it so I put the neovim team until we can
find a user wanting to maintain this.


Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../editors/vim/plugins/overrides.nix         |  6 ++++
 pkgs/by-name/mc/mcp-hub/package.nix           | 33 +++++++++++++++++++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-hub/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 25076d25a338..a4e94b4471ee 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -40,6 +40,7 @@
   libgit2,
   manix,
   llvmPackages,
+  mcp-hub,
   neovim-unwrapped,
   nix,
   nodejs,
@@ -2583,11 +2584,16 @@ assertNoAdditions {
 
   mcphub-nvim = super.mcphub-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
+
     checkInputs = [
       # Required by mcphub.extensions.luali
       self.lualine-nvim
     ];
 
+    runtimeDeps = [
+      mcp-hub
+    ];
+
     nvimSkipModules = [
       # ENOENT: no such file or directory (cmd): 'npm'
       "bundled_build"
diff --git a/pkgs/by-name/mc/mcp-hub/package.nix b/pkgs/by-name/mc/mcp-hub/package.nix
new file mode 100644
index 000000000000..2cca4a2538b7
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-hub/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "mcp-hub";
+  version = "4.2.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ravitemer";
+    repo = "mcp-hub";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KakvXZf0vjdqzyT+LsAKHEr4GLICGXPmxl1hZ3tI7Yg=";
+  };
+
+  npmDepsHash = "sha256-nyenuxsKRAL0PU/UPSJsz8ftHIF+LBTGdygTqxti38g=";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Centralized manager for Model Context Protocol (MCP) servers";
+    homepage = "https://github.com/ravitemer/mcp-hub";
+    changelog = "https://github.com/ravitemer/mcp-hub/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.neovim ];
+    mainProgram = "mcp-hub";
+  };
+})
