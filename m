From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.nomad: init at 2025.11.2
Date: Mon, 08 Dec 2025 16:15:56 +0000
Message-ID: <469029.patch.33a1cf981028@nixpkgs.nixlore.dev>
In-Reply-To: <469029@nixpkgs.nixlore.dev>
References: <469029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469029/commits/33a1cf98102865f4918af4f24e817db11f8b950e
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/non-generated/nomad/default.nix   | 72 +++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/non-generated/nomad/default.nix

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/nomad/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/nomad/default.nix
new file mode 100644
index 000000000000..5296b73e587f
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/non-generated/nomad/default.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  nix-update-script,
+  pkg-config,
+  stdenv,
+  dbus,
+}:
+rustPlatform.buildRustPackage (self: {
+  pname = "nomad";
+  version = "2025.11.2";
+  src = fetchFromGitHub {
+    owner = "nomad";
+    repo = "nomad";
+    tag = self.version;
+    hash = "sha256-fF70G5fTrOHKxZ/EB6+Q0pyOEjfvAd30BL70xr3DKeM=";
+  };
+
+  cargoHash = "sha256-tNFCT5Puddj2K2HCQd/ENdmZ6mSruWczA3RvbTrEeQg=";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+  ];
+
+  buildInputs = lib.lists.optionals stdenv.isLinux [
+    dbus
+  ];
+
+  # cargo xtask builds & installs the Neovim plugin
+  buildPhase = ''
+    runHook preBuild
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out
+    cargo xtask neovim build --release --out-dir=$out
+    runHook postInstall
+  '';
+
+  # arboard_impl::tests::clipboard_set_get_cycle fails
+  doCheck = false;
+
+  env = {
+    RUSTC_BOOTSTRAP = 1; # We need rust unstable features
+
+    # nomad's `version` build script tries to determine the version using git if these are not set.
+    RELEASE_TAG = self.version;
+    COMMIT_HASH = self.src.rev;
+    COMMIT_UNIX_TIMESTAMP = "0";
+  };
+
+  passthru = {
+    vimPlugin = true;
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Real-time collaborative editing in Neovim";
+    homepage = "https://github.com/nomad/nomad";
+    changelog = "https://github.com/nomad/nomad/blob/${self.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      mrcjkb
+    ];
+  };
+})
