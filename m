From: "Brancen Gregory" <brancengregory@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] arf: init at 0.5.2
Date: Wed, 08 Apr 2026 08:01:40 +0000
Message-ID: <507808.patch.d42a84c95292@nixpkgs.nixlore.dev>
In-Reply-To: <507808@nixpkgs.nixlore.dev>
References: <507808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507808/commits/d42a84c95292fc7e875e49d9834ed8235877dce6
X-GitHub-Login: brancengregory
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arf/package.nix        | 89 ++++++++++++++++++++++++++
 pkgs/by-name/ar/arfWrapper/package.nix | 63 ++++++++++++++++++
 2 files changed, 152 insertions(+)
 create mode 100644 pkgs/by-name/ar/arf/package.nix
 create mode 100644 pkgs/by-name/ar/arfWrapper/package.nix

diff --git a/pkgs/by-name/ar/arf/package.nix b/pkgs/by-name/ar/arf/package.nix
new file mode 100644
index 000000000000..63f07b2d97ce
--- /dev/null
+++ b/pkgs/by-name/ar/arf/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  R,
+  rPackages,
+  bashInteractive,
+  writableTmpDirAsHomeHook,
+  air-formatter,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "arf";
+  version = "0.5.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "eitsupi";
+    repo = "arf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cmIx03Ll5HryrrHAmQ2B5WenAmIWqehCM3MzjoGSvyk=";
+  };
+
+  cargoHash = "sha256-q5Xe95JfkqzNv1CzBFDg/WKqu4g4vnrKLE52qPDU2Bo=";
+
+  # The test suite spawns helper scripts with a `#!/bin/sh` shebang, which does
+  # not exist inside the build sandbox.
+  postPatch = ''
+    substituteInPlace \
+      crates/arf-console/src/external/formatter.rs \
+      crates/arf-console/tests/resolve_tests.rs \
+      crates/arf-console/tests/tui/prompt.rs \
+      crates/arf-console/tests/tui/reprex.rs \
+      --replace-fail '#!/bin/sh' '#!${lib.getExe bashInteractive}'
+  '';
+
+  # The tests spawn R and the R packages `dplyr`/`askpass` (plus their
+  # transitive dependencies). `R` in `buildInputs` is needed so that R's setup
+  # hook populates `R_LIBS_SITE`; `R` in `nativeCheckInputs` is needed so that
+  # `R` itself is on `PATH` (`buildRustPackage` sets `strictDeps`).
+  buildInputs = [
+    R
+    rPackages.askpass
+    rPackages.dplyr
+  ];
+
+  nativeCheckInputs = [
+    air-formatter
+    bashInteractive
+    R
+    writableTmpDirAsHomeHook
+  ];
+
+  preCheck = ''
+    export TERM=xterm-256color
+    export LANG=C.UTF-8
+    export LC_ALL=C.UTF-8
+  '';
+
+  # `history_menu_selection_replaces_existing_buffer` relies on pty timing, and
+  # `formatter_process_receives_stdin_and_expected_arguments` races with the
+  # sandbox filesystem (`ExecutableFileBusy`/ETXTBSY); both are flaky here.
+  checkFlags = [
+    "--skip=history::history_menu_selection_replaces_existing_buffer"
+    "--skip=external::formatter::tests::formatter_process_receives_stdin_and_expected_arguments"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Alternative R Frontend — a modern R console written in Rust";
+    homepage = "https://github.com/eitsupi/arf";
+    changelog = "https://github.com/eitsupi/arf/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "arf";
+    maintainers = [
+      lib.maintainers.brancengregory
+      lib.maintainers.chvp
+    ];
+  };
+})
diff --git a/pkgs/by-name/ar/arfWrapper/package.nix b/pkgs/by-name/ar/arfWrapper/package.nix
new file mode 100644
index 000000000000..82168bec6994
--- /dev/null
+++ b/pkgs/by-name/ar/arfWrapper/package.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  runCommand,
+  R,
+  arf,
+  makeBinaryWrapper,
+  rPackages,
+  recommendedPackages ? (
+    with rPackages;
+    [
+      boot
+      class
+      cluster
+      codetools
+      foreign
+      KernSmooth
+      lattice
+      MASS
+      Matrix
+      mgcv
+      nlme
+      nnet
+      rpart
+      spatial
+      survival
+    ]
+  ),
+  packages ? [ ],
+}:
+
+runCommand (arf.name + "-wrapper")
+  {
+    strictDeps = true;
+    __structuredAttrs = true;
+
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    buildInputs = [
+      arf
+    ]
+    ++ recommendedPackages
+    ++ packages;
+
+    nativeBuildInputs = [
+      makeBinaryWrapper
+      R
+    ];
+
+    passthru = { inherit recommendedPackages; };
+
+    meta = arf.meta // {
+      # To prevent builds on hydra
+      hydraPlatforms = [ ];
+      # prefer wrapper over the package
+      priority = (arf.meta.priority or lib.meta.defaultPriority) - 1;
+    };
+  }
+  ''
+    makeWrapper "${lib.getExe arf}" "$out/bin/arf" \
+      --prefix "PATH" ":" "${R}/bin" \
+      --prefix "R_LIBS_SITE" ":" "$R_LIBS_SITE"
+  ''
