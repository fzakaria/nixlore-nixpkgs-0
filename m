From: "alikaansun" <77810345+alikaansun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vimPlugins.jupynvim: init at 0.4.4
Date: Sun, 09 Aug 2026 15:28:33 +0000
Message-ID: <550829.patch.c4999317c24a@nixpkgs.nixlore.dev>
In-Reply-To: <550829@nixpkgs.nixlore.dev>
References: <550829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550829/commits/c4999317c24a2bff7e6f3a77c2de7427234078e7
X-GitHub-Login: alikaansun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
Co-authored-by: Marc Jakobi <marc@jakobi.dev>
---
 .../non-generated/jupynvim/default.nix        | 55 +++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
new file mode 100644
index 000000000000..1d3c70866d6a
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  fetchFromGitHub,
+  nix-update-script,
+  rustPlatform,
+  vimUtils,
+}:
+let
+  version = "0.4.4";
+  src = fetchFromGitHub {
+    owner = "sheng-tse";
+    repo = "jupynvim";
+    tag = "v${version}";
+    hash = "sha256-DJinRfxOoSj8xnWUnpPd14mA8zMQmLhavmJsUz4h2XQ=";
+  };
+  jupynvim-core = rustPlatform.buildRustPackage {
+    pname = "jupynvim-core";
+    inherit version src;
+
+    sourceRoot = "${src.name}/core";
+
+    cargoHash = "sha256-cZKHYCFtzU1ULNp7TY/4/l6SrzGF3ghnBF5y5nvxuWw=";
+
+    meta.mainProgram = "jupynvim-core";
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "jupynvim";
+  inherit version src;
+
+  # Upstream resolves the backend from an in-tree build directory that only
+  # exists once its install hook has downloaded or built one.
+  postInstall = ''
+    rm -rf $out/core
+    substituteInPlace $out/lua/jupynvim/backend/connect.lua \
+      --replace-fail 'M._plugin_root() .. "/core/target/release/jupynvim-core"' \
+                     '"${lib.getExe jupynvim-core}"'
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "vimPlugins.jupynvim.jupynvim-core";
+    };
+
+    # needed for the update script
+    inherit jupynvim-core;
+  };
+
+  meta = {
+    description = "Jupyter notebooks in Neovim with native cell rendering and kernel execution";
+    homepage = "https://github.com/sheng-tse/jupynvim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ alikaansun ];
+  };
+}
