From: "bitbloxhub" <45184892+bitbloxhub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jupyter-api-nvim: init at 2026-01-10
Date: Sat, 10 Jan 2026 23:00:36 +0000
Message-ID: <478850.patch.47e688683177@nixpkgs.nixlore.dev>
In-Reply-To: <478850@nixpkgs.nixlore.dev>
References: <478850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478850/commits/47e6886831778df3399f0ba60f994fabc7148348
X-GitHub-Login: bitbloxhub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jupyter-api-nvim/default.nix              | 59 +++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix
new file mode 100644
index 000000000000..0323b5ac9db7
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/jupyter-api-nvim/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  stdenv,
+  vimUtils,
+  nix-update-script,
+  gitMinimal,
+}:
+let
+  version = "0-unstable-2026-01-10";
+  src = fetchFromGitHub {
+    owner = "bitbloxhub";
+    repo = "jupyter-api.nvim";
+    rev = "5dd157fd8cd9ef6d20075c0809f54c9f7af23e43";
+    hash = "sha256-N9Z7SaWeT8b2N3EtwwRLW7DCiQk0+tCd9e573DSq7SQ=";
+  };
+  jupyter-api-nvim-lib = rustPlatform.buildRustPackage {
+    inherit version src;
+    pname = "jupyter-api-nvim-lib";
+
+    cargoHash = "sha256-Oe6NnnNBY2nzYkNYucPpR6iV/8a6/9ZUytKpdHWY+So=";
+
+    env = {
+      # Allow undefined symbols on Darwin - they will be provided by Neovim's LuaJIT runtime
+      RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
+    };
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "jupyter-api.nvim";
+  inherit version src;
+  preInstall =
+    let
+      ext = stdenv.hostPlatform.extensions.sharedLibrary;
+    in
+    ''
+      mkdir -p target/release
+      ln -s ${jupyter-api-nvim-lib}/lib/libjupyter_api_nvim${ext} target/release/libjupyter_api_nvim${ext}
+    '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "vimPlugins.jupyter-api-nvim.jupyter-api-nvim-lib";
+    };
+
+    # needed for the update script
+    inherit jupyter-api-nvim-lib;
+  };
+
+  meta = {
+    description = "Library for interacting with Jupyter kernels from Neovim Lua";
+    homepage = "https://github.com/bitbloxhub/jupyter-api.nvim/";
+    license = lib.licenses.isc;
+    maintainers = with lib.maintainers; [
+      bitbloxhub
+    ];
+  };
+}
