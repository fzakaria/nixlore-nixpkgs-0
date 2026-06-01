From: "Ivy Pierlot" <ivyp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.difftastic-nvim: init at 0.0.9
Date: Mon, 01 Jun 2026 03:55:32 +0000
Message-ID: <526605.patch.2fb8f5e5a4c3@nixpkgs.nixlore.dev>
In-Reply-To: <526605@nixpkgs.nixlore.dev>
References: <526605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526605/commits/2fb8f5e5a4c3cd920a6294cee674fecc45e2778f
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../non-generated/difftastic-nvim/default.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
new file mode 100644
index 000000000000..f6b056b1391d
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/difftastic-nvim/default.nix
@@ -0,0 +1,63 @@
+{
+  vimPlugins,
+  lib,
+  vimUtils,
+  rustPlatform,
+  stdenv,
+  nix-update-script,
+  fetchFromGitHub,
+}:
+let
+  version = "0.0.9";
+  src = fetchFromGitHub {
+    owner = "clabby";
+    repo = "difftastic.nvim";
+    rev = "6041ef0244b3fecf3b7f07de9af8cfbf8dbc4945";
+    hash = "sha256-23NGKhytF3OsLJgdrC51IH/sIGoqe/yBfmPsZKHOMSk=";
+  };
+
+  difftastic-nvim-lib = rustPlatform.buildRustPackage {
+    pname = "difftastic-nvim-lib";
+    inherit version src;
+    cargoHash = "sha256-VSlFlLa4knQ7bH8yFHSKTTtt1cQ76dstlCdWBAtkf1I=";
+    postInstall = ''
+      ln -s $out/lib/libdifftastic_nvim${stdenv.hostPlatform.extensions.sharedLibrary} $out/lib/difftastic_nvim.so
+    '';
+    env.RUSTFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-C link-arg=-undefined -C link-arg=dynamic_lookup";
+  };
+in
+vimUtils.buildVimPlugin {
+  pname = "difftastic-nvim";
+  inherit version src;
+  dependencies = [
+    vimPlugins.nui-nvim
+  ];
+
+  postPatch = ''
+    substituteInPlace lua/difftastic-nvim/binary.lua \
+      --replace-fail \
+      'release_dir = plugin_root .. "/target/release"' \
+      "release_dir = '${difftastic-nvim-lib}/lib'"
+  '';
+
+  passthru = {
+    updateScript = nix-update-script {
+      attrPath = "vimPlugins.difftastic-nvim.difftastic-nvim-lib";
+    };
+
+    # needed for the update script
+    inherit difftastic-nvim-lib;
+
+  };
+
+  meta = {
+    description = "Neovim plugin that displays difftastic's structural diffs in a side-by-side view with syntax highlighting";
+    homepage = "https://github.com/clabby/difftastic.nvim/";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.unix;
+
+    maintainers = with lib.maintainers; [
+      auscyber
+    ];
+  };
+}
