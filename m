From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.fff-nvim: init at 0-unstable-2025-10-18
Date: Sun, 19 Oct 2025 10:44:53 +0000
Message-ID: <453501.patch.07c4866d6d24@nixpkgs.nixlore.dev>
In-Reply-To: <453501@nixpkgs.nixlore.dev>
References: <453501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453501/commits/07c4866d6d245a8d27ac5193629bf6ddadc46818
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../non-generated/fff-nvim/default.nix        | 75 +++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
new file mode 100644
index 000000000000..cdc65b28f936
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/fff-nvim/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  perl,
+  openssl,
+  vimUtils,
+  nix-update-script,
+}:
+let
+  version = "0-unstable-2025-10-18";
+  src = fetchFromGitHub {
+    owner = "dmtrKovalenko";
+    repo = "fff.nvim";
+    rev = "ee8bd6e839ff3e70660e794d79d4ce26a33a8e1e";
+    hash = "sha256-Wj6YLTUqLzOngiSDkM3ci85WwdQgjoonwHbvXyvN9cE=";
+  };
+  fff-nvim-lib = rustPlatform.buildRustPackage {
+    pname = "fff-nvim-lib";
+    inherit version src;
+
+    postPatch = ''
+      substituteInPlace $cargoDepsCopy/neo_frizbee*/src/lib.rs \
+        --replace-fail "#![feature(avx512_target_feature)]" ""
+    '';
+
+    cargoHash = "sha256-ZZt4BlMgRik4LH92F5cgS84WI1Jeuw68jP+y1+QXfDE=";
+
+    nativeBuildInputs = [
+      pkg-config
+      perl
+    ];
+
+    buildInputs = [
+      openssl
+    ];
+
+    env = {
+      RUSTC_BOOTSTRAP = 1; # We need rust unstable features
+
+      OPENSSL_NO_VENDOR = true;
+    };
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "fff.nvim";
+  inherit version src;
+
+  postPatch = ''
+    substituteInPlace lua/fff/download.lua \
+      --replace-fail \
+        "return plugin_dir .. '/../target'" \
+        "return '${fff-nvim-lib}/lib'"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [ "--version=branch" ];
+      attrPath = "vimPlugins.fff-nvim.fff-nvim-lib";
+    };
+
+    # needed for the update script
+    inherit fff-nvim-lib;
+  };
+
+  meta = {
+    description = "Fast Fuzzy File Finder for Neovim";
+    homepage = "https://github.com/dmtrKovalenko/fff.nvim";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
+  };
+}
