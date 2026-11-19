From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codediff: init at 0.28.1
Date: Thu, 19 Nov 2026 20:21:55 +0000
Message-ID: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
In-Reply-To: <590580@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580/commits/70fed8e03a228948f428265be84bce77520eec35
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A terminal reviewer for Git changes. It's notably used be `codediff-nvim` to provide native files watching capabilities

codediff-nvim: Configure env variables for `codediff-watcher`

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
---
 .../editors/vim/plugins/overrides.nix         | 10 +++
 pkgs/by-name/co/codediff/package.nix          | 80 +++++++++++++++++++
 2 files changed, 90 insertions(+)
 create mode 100644 pkgs/by-name/co/codediff/package.nix

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index a1d46e7bb5ed..de34e2277397 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -17,6 +17,7 @@
   notmuch,
   file,
   charm-freeze,
+  codediff,
   code-minimap,
   dailies,
   dasht,
@@ -937,6 +938,15 @@ assertNoAdditions {
     ];
   };
 
+  codediff-nvim = super.codediff-nvim.overrideAttrs (old: {
+    passthru = old.passthru // {
+      initLua = ''
+        vim.env.CODEDIFF_WATCHER_NO_AUTO_INSTALL = 1
+        vim.env.CODEDIFF_WATCHER_PATH = "${lib.getExe' codediff "codediff-watcher"}"
+      '';
+    };
+  });
+
   codesettings-nvim = super.codesettings-nvim.overrideAttrs {
     # This module is a build CLI and should not be `require`d directly!
     nvimSkipModules = [ "codesettings.build.cli" ];
diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
new file mode 100644
index 000000000000..db4b0f247cd2
--- /dev/null
+++ b/pkgs/by-name/co/codediff/package.nix
@@ -0,0 +1,80 @@
+{
+  clangStdenv,
+  fetchFromGitHub,
+  gitMinimal,
+  lib,
+  oniguruma,
+  pkg-config,
+  rustPlatform,
+  useMoldLinker,
+  withMold ? clangStdenv.hostPlatform.isLinux,
+}:
+
+let
+  stdenv = if withMold then useMoldLinker clangStdenv else clangStdenv;
+in
+rustPlatform.buildRustPackage.override { inherit stdenv; } (finalAttrs: {
+  pname = "codediff";
+  version = "0.28.1";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "esmuellert";
+    repo = "codediff";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-kI/dGVlKc0XcAViCP8kzuqE90YEaKZ1eJsncV0esEtw=";
+  };
+
+  cargoHash = "sha256-gQKJPoZdV9XtFHbove8NXZEGdwaJQDVeZfrgtYd2iIA=";
+
+  # Build only the shipped binaries; `xtask` is dev-only tooling.
+  cargoBuildFlags = [
+    "--bin"
+    "codediff"
+    "--bin"
+    "codediff-watcher"
+  ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    oniguruma
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+  ];
+
+  cargoTestFlags = [
+    # Exclude the dev-only xtask crate from the test run.
+    # --exclude is a cargo flag (requires --workspace), so it must go here,
+    # not in checkFlags (those are passed to the test binary after `--`).
+    "--workspace"
+    "--exclude=xtask"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # The watcher tests fail with "unable to start FSEvent stream",
+    # as FSEvents is not available in the darwin sandbox
+    "--exclude=watcher"
+  ];
+
+  checkFlags = [
+    # The build directory is not a git repository, so this test cannot pass
+    # in the Nix sandbox.
+    "--skip=it_works_on_this_repository"
+    # These tests spawn the binary on a real PTY, which is not available
+    # in the Nix build sandbox.
+    "--skip=terminal::"
+  ];
+
+  meta = {
+    description = "Terminal reviewer for Git changes";
+    homepage = "https://github.com/esmuellert/codediff";
+    changelog = "https://github.com/esmuellert/codediff/releases/tag/${finalAttrs.src.tag}";
+    maintainers = [ lib.maintainers.FirelightFlagboy ];
+    license = lib.licenses.mit;
+    mainProgram = "codediff";
+    platforms = lib.platforms.all;
+  };
+})
