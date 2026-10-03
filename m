From: "ercao" <vip@ercao.cn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nix-pins: init at 0.1.0
Date: Sat, 03 Oct 2026 13:27:57 +0000
Message-ID: <569800.patch.c91c44223934@nixpkgs.nixlore.dev>
In-Reply-To: <569800@nixpkgs.nixlore.dev>
References: <569800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569800/commits/c91c44223934ee288ced6f2bb533cd1950df21dc
X-GitHub-Login: ercao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-pins/package.nix | 92 ++++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-pins/package.nix

diff --git a/pkgs/by-name/ni/nix-pins/package.nix b/pkgs/by-name/ni/nix-pins/package.nix
new file mode 100644
index 000000000000..0700cadecfb1
--- /dev/null
+++ b/pkgs/by-name/ni/nix-pins/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  makeWrapper,
+  bash,
+  git,
+  nix,
+  path,
+  libiconv,
+  versionCheckHook,
+  nix-update-script,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-pins";
+  version = "0.1.0";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ercao";
+    repo = "nix-pins";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tcLTSMvYyiXDNxU2bfJGDMa80mhAViTSFjbsx+vhpS8=";
+  };
+
+  cargoHash = "sha256-c/gbQq5QFJLUTBHoT4BGadvtA8Ag2a5ogWIvVXp8KYU=";
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  env.NIX_PINS_EVALUATOR = "${placeholder "out"}/share/nix-pins/nix/evaluator.nix";
+
+  postPatch = ''
+    # These scripts are generated at test runtime, after patchShebangs runs.
+    substituteInPlace crates/cli/tests/cli.rs \
+      --replace-fail '#!/bin/sh' '#!${stdenv.shell}'
+  '';
+
+  nativeCheckInputs = [
+    git
+    nix
+  ];
+
+  preCheck = ''
+    export HOME="$TMPDIR/home"
+    mkdir -p "$HOME"
+    export NIX_REMOTE="local?root=$TMPDIR/nix-store"
+    export NIX_PATH="nixpkgs=${lib.cleanSource path}"
+    export NIX_CONFIG=$'experimental-features = nix-command flakes\nsubstituters =\nbuild-users-group ='
+  '';
+
+  # HTTP checker tests use a loopback server.
+  __darwinAllowLocalNetworking = true;
+
+  checkFlags = [
+    "--test-threads=1"
+    # These probes fetch real upstream sources and dependencies.
+    "--skip=probe::tests::orthogonal_git_and_url_fetchers_evaluate_through_the_public_nix_seam"
+    "--skip=probe::tests::probes_real_github_go_and_npm_derivations"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/nix-pins
+    cp -R nix $out/share/nix-pins/
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nix-pins --suffix PATH : ${
+      lib.makeBinPath [
+        bash
+        git
+        nix
+      ]
+    }
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lock source and dependency hashes for Nix packages";
+    homepage = "https://github.com/ercao/nix-pins";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ercao ];
+    mainProgram = "nix-pins";
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
+  };
+})
