From: "Vlad Petrov" <ejiek@tpobeh.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitbutler-cli: init at 0.19.7
Date: Sat, 11 Apr 2026 20:50:24 +0000
Message-ID: <509081.patch.ca6b1f25877c@nixpkgs.nixlore.dev>
In-Reply-To: <509081@nixpkgs.nixlore.dev>
References: <509081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509081/commits/ca6b1f25877c067b377d90454587edd821403450
X-GitHub-Login: ejiektpobehuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbutler-cli/package.nix | 111 ++++++++++++++++++++++
 pkgs/by-name/gi/gitbutler/package.nix     |   4 +-
 2 files changed, 113 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/gi/gitbutler-cli/package.nix

diff --git a/pkgs/by-name/gi/gitbutler-cli/package.nix b/pkgs/by-name/gi/gitbutler-cli/package.nix
new file mode 100644
index 000000000000..800fa2cf1a3b
--- /dev/null
+++ b/pkgs/by-name/gi/gitbutler-cli/package.nix
@@ -0,0 +1,111 @@
+{
+  lib,
+  cmake,
+  dbus,
+  fetchFromGitHub,
+  git,
+  libgit2,
+  makeWrapper,
+  nix-update-script,
+  openssl,
+  perl,
+  pkg-config,
+  rustPlatform,
+  stdenv,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "gitbutler-cli";
+  version = "0.19.7";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "gitbutlerapp";
+    repo = "gitbutler";
+    tag = "release/${finalAttrs.version}";
+    hash = "sha256-ppl1noikPwTvG/XT7iYG41+9ZZO8i0x2L+odeEzRP1s=";
+  };
+
+  cargoHash = "sha256-xW/eO+AQQUBN2MrixNx3LKhwMookkKuX5LF4DSWQKKY=";
+
+  # `but` needs `gitbutler-git-askpass` and `gitbutler-git-setsid` for push/fetch operations
+  cargoBuildFlags = [
+    "--package=but"
+    "--package=gitbutler-git"
+  ];
+
+  cargoTestFlags = [
+    "--package"
+    "but"
+    "--"
+    # TUI tests require filesystem/git access unavailable in the sandbox
+    "--skip=command::legacy::status::tui::tests"
+    # Archive at 'tests/fixtures/generated-archives/[...].tar' not found [..] Error: No such file or directory (os error 2)
+    "--skip=merge_first_branch_into_gb_local_and_verify_rebase"
+    "--skip=json_output_with_dangling_commits"
+    "--skip=two_dangling_commits_different_branches"
+  ];
+
+  buildFeatures = [
+    "packaged-but-distribution"
+  ];
+
+  # cargo-auditable fails because `but-db` uses `dep:tokio`
+  auditable = false;
+
+  nativeBuildInputs = [
+    cmake # Required by `aws-lc-sys` crate
+    makeWrapper
+    perl # Required by `aws-lc-sys` crate
+    pkg-config
+  ];
+
+  buildInputs = [
+    libgit2
+    openssl
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux dbus; # Required by `libdbus-sys` via `keyring` crate
+
+  nativeCheckInputs = [ git ];
+
+  # Place helper binaries alongside `but` so it can find them at runtime
+  postInstall = ''
+    mkdir -p $out/libexec/gitbutler-cli
+    mv $out/bin/but $out/libexec/gitbutler-cli/but
+    mv $out/bin/gitbutler-git-askpass $out/libexec/gitbutler-cli/gitbutler-git-askpass
+    mv $out/bin/gitbutler-git-setsid $out/libexec/gitbutler-cli/gitbutler-git-setsid
+    makeWrapper $out/libexec/gitbutler-cli/but $out/bin/but
+  '';
+
+  env = {
+    # task tracing requires Tokio to be built with RUSTFLAGS="--cfg tokio_unstable"
+    RUSTFLAGS = "--cfg tokio_unstable";
+
+    OPENSSL_NO_VENDOR = true;
+    LIBGIT2_NO_VENDOR = 1;
+  };
+
+  passthru = {
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "release/(.*)"
+      ];
+    };
+  };
+
+  meta = {
+    description = "Git CLI client `but` for simultaneous branches on top of your existing workflow";
+    homepage = "https://gitbutler.com";
+    changelog = "https://github.com/gitbutlerapp/gitbutler/releases/tag/release/${finalAttrs.version}";
+    license = lib.licenses.fsl11Mit;
+    maintainers = with lib.maintainers; [
+      ejiektpobehuk
+      getchoo
+      techknowlogick
+    ];
+    mainProgram = "but";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index 835b7e19bded..cb9b1c33ab7b 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -40,8 +40,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   # Let Tauri know what version we're building and deactivate the built-in updater
-  # Note: .bundle.externalBin doesn't include `"but"` at the moment
-  #       as that'd require more build adjustments
+  # Note: .bundle.externalBin doesn't include `"but"` - the `but` CLI
+  #       is packaged separately as `gitbutler-cli`
   postPatch = ''
     tauriConfRelease="crates/gitbutler-tauri/tauri.conf.release.json"
     jq '.
