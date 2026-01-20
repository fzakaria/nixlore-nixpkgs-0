From: "koi" <me@koi.rip>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.evergarden-nvim: init at 0-unstable-2026-01-11
Date: Tue, 20 Jan 2026 23:55:31 +0000
Message-ID: <482126.patch.71e348d57d09@nixpkgs.nixlore.dev>
In-Reply-To: <482126@nixpkgs.nixlore.dev>
References: <482126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482126/commits/71e348d57d09224dc8d7f37c18ec1e1986cb1389
X-GitHub-Login: koibtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vim/plugins/generated.nix | 12 ++++++++++++
 pkgs/applications/editors/vim/plugins/overrides.nix |  8 ++++++++
 2 files changed, 20 insertions(+)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index 2eb98b47b316..320ef4b52cee 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -5072,6 +5072,18 @@ final: prev: {
     meta.hydraPlatforms = [ ];
   };
 
+  evergarden-nvim = buildVimPlugin {
+    pname = "nvim";
+    version = "0-unstable-2026-01-11";
+    src = fetchgit {
+      url = "https://codeberg.org/evergarden/nvim";
+      rev = "124f7d142ed328fe413888b10ae39d94ee695560";
+      hash = "sha256-TeWsXdiCbNCFWMgCixDIu2yQ7R8uTWVScben6rOPsx8=";
+    };
+    meta.homepage = "https://codeberg.org/everviolet/nvim";
+    meta.hydraPlatforms = [ ];
+  };
+
   executor-nvim = buildVimPlugin {
     pname = "executor.nvim";
     version = "0-unstable-2025-08-15";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fcbab1410c7e..8744ae65b504 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -1211,6 +1211,14 @@ assertNoAdditions {
     '';
   };
 
+  evergarden-nvim = super.evergarden-nvim.overrideAttrs {
+    # optional modules
+    nvimSkipModules = [
+      "evergarden.extras"
+      "minidoc"
+    ];
+  };
+
   executor-nvim = super.executor-nvim.overrideAttrs {
     dependencies = [ self.nui-nvim ];
   };
