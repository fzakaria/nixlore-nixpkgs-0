From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] trailbase: init at 0.32.2
Date: Fri, 14 Aug 2026 19:10:05 +0000
Message-ID: <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
In-Reply-To: <552737@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737/commits/8c996ba5679fedff99b06e962b2f998e856068c5
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TrailBase is an NLnet/NGI-funded single-executable Firebase alternative
with type-safe APIs, auth, and an admin UI.

https://trailbase.io

Assisted-by: Grok 4.6 (xAI)
---
 pkgs/by-name/tr/trailbase/package.nix         | 123 ++++++++++++++++++
 pkgs/by-name/tr/trailbase/service.nix         |  84 ++++++++++++
 .../tr/trailbase/skip-pnpm-install.patch      |  81 ++++++++++++
 3 files changed, 288 insertions(+)
 create mode 100644 pkgs/by-name/tr/trailbase/package.nix
 create mode 100644 pkgs/by-name/tr/trailbase/service.nix
 create mode 100644 pkgs/by-name/tr/trailbase/skip-pnpm-install.patch

diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
new file mode 100644
index 000000000000..2ca06a58f780
--- /dev/null
+++ b/pkgs/by-name/tr/trailbase/package.nix
@@ -0,0 +1,123 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  pkg-config,
+  protobuf,
+  cmake,
+  cacert,
+  geos,
+  nodejs,
+  pnpm_11,
+  pnpmConfigHook,
+  versionCheckHook,
+  nix-update-script,
+  nixosTests,
+}:
+
+let
+  pnpm = pnpm_11;
+in
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "trailbase";
+  version = "0.32.2";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "trailbaseio";
+    repo = "trailbase";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b+HtxTg9UN5uvix9FkzRnRr7eP6dLVGz0v8UPqeTqaM=";
+    fetchSubmodules = true;
+  };
+
+  cargoHash = "sha256-RUbP49jXJj8UC2Sww0UlH8uyEpkshi2gewNqZ7XYeG4=";
+
+  patches = [ ./skip-pnpm-install.patch ];
+
+  # Skip cargo's workspace-wide pnpm install; pnpmConfigHook already did it.
+  env.TRAILBASE_SKIP_PNPM_INSTALL = "1";
+
+  # Package plus its workspace dependencies:
+  # https://pnpm.io/filtering#--filter-package_name-1
+  pnpmWorkspaces = [ "trailbase-admin-ui..." ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
+    inherit pnpm;
+    fetcherVersion = 4;
+    hash = "sha256-ue2hqveVMWEIB9GUD3NCohPO2VW2G+17L/OqLhz6UeE=";
+  };
+
+  # wasmtime's cargo-auditable build is broken:
+  # https://github.com/rust-secure-code/cargo-auditable/issues/124
+  auditable = false;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    protobuf
+    nodejs
+    pnpm
+    pnpmConfigHook
+    rustPlatform.bindgenHook
+  ];
+
+  buildInputs = [ geos ];
+
+  postPatch = ''
+    # `trail --version` prints the git tag. fetchFromGitHub has no .git.
+    substituteInPlace crates/build/src/version.rs \
+      --replace-fail 'get_output("git", &["describe", "--tags", "--match=v*", "--long"])' \
+      'Some("v${finalAttrs.version}".to_string())'
+  '';
+
+  cargoBuildFlags = [
+    "--bin"
+    "trail"
+  ];
+
+  # test_utils is behind `#[cfg(debug_assertions)]`.
+  checkType = "debug";
+
+  # reqwest/rustls refuses to build a client without a CA bundle,
+  # even for the local HTTP OAuth mock.
+  nativeCheckInputs = [ cacert ];
+
+  # Full client e2e needs a seeded depot, WASM guests, and email.
+  # The NixOS test covers login + record CRUD against the packaged server.
+  checkFlags = [ "--skip=client_integration_test" ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) trailbase;
+    };
+    services.default = {
+      imports = [ (lib.modules.importApply ./service.nix { }) ];
+      trailbase.package = lib.mkDefault finalAttrs.finalPackage;
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Single-executable Firebase alternative with type-safe APIs, auth, and an admin UI";
+    homepage = "https://trailbase.io";
+    changelog = "https://github.com/trailbaseio/trailbase/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.osl3;
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+    mainProgram = "trail";
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/tr/trailbase/service.nix b/pkgs/by-name/tr/trailbase/service.nix
new file mode 100644
index 000000000000..1eaafc4baa42
--- /dev/null
+++ b/pkgs/by-name/tr/trailbase/service.nix
@@ -0,0 +1,84 @@
+# Non-module dependencies (`importApply`)
+{ }:
+
+# Service module
+{
+  lib,
+  config,
+  options,
+  ...
+}:
+let
+  inherit (lib)
+    getExe
+    mkOption
+    types
+    ;
+  cfg = config.trailbase;
+in
+{
+  _class = "service";
+
+  meta = {
+    maintainers = [ lib.maintainers.lucasew ];
+    teams = [ lib.teams.ngi ];
+  };
+
+  options = {
+    trailbase = {
+      package = mkOption {
+        description = "Package to use for TrailBase.";
+        defaultText = "The package that provided this module.";
+        type = types.package;
+      };
+
+      address = mkOption {
+        description = "Authority (`<host>:<port>`) the HTTP server binds to.";
+        type = types.str;
+        default = "127.0.0.1:4000";
+        example = "0.0.0.0:4000";
+      };
+
+      depot = mkOption {
+        description = "Directory for runtime files including the databases.";
+        type = types.str;
+        default = "/var/lib/trailbase";
+      };
+
+      extraArgs = mkOption {
+        description = "Extra arguments to pass to `trail run`.";
+        type = types.listOf types.str;
+        default = [ ];
+      };
+    };
+  };
+
+  config = {
+    process.argv = [
+      (getExe cfg.package)
+      "--depot"
+      cfg.depot
+      "run"
+      "--address"
+      cfg.address
+    ]
+    ++ cfg.extraArgs;
+  }
+  // lib.optionalAttrs (options ? systemd) {
+    systemd.service = {
+      description = "TrailBase";
+      after = [ "network.target" ];
+      wants = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        DynamicUser = true;
+        StateDirectory = "trailbase";
+        StateDirectoryMode = "0700";
+        WorkingDirectory = "%S/trailbase";
+        UMask = "0077";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/tr/trailbase/skip-pnpm-install.patch b/pkgs/by-name/tr/trailbase/skip-pnpm-install.patch
new file mode 100644
index 000000000000..f4292029b583
--- /dev/null
+++ b/pkgs/by-name/tr/trailbase/skip-pnpm-install.patch
@@ -0,0 +1,81 @@
+Skip workspace-wide `pnpm install` when JS deps are already installed.
+
+Nixpkgs installs the filtered admin UI workspace via pnpmConfigHook.
+A second install walks every workspace member and fails offline.
+
+--- a/crates/build/src/lib.rs
++++ b/crates/build/src/lib.rs
+@@ -92,39 +92,43 @@
+     Ok("TRUE") | Ok("true") | Ok("1")
+   );
+ 
+-  // Note that `--frozen-lockfile` and `-ignore-workspace` are practically exclusive
+-  // Because ignoring the workspace one, will require to create a new lockfile.
+-  let out_dir = std::env::var("OUT_DIR").unwrap();
+-  let build_result = if out_dir.contains("target/package") {
+-    // When we build cargo packages, we cannot rely on the workspace itself and prior installs.
+-    pnpm_run(&["--dir", &path, "install", "--ignore-workspace"])
+-  } else {
+-    // `trailbase-assets` and `trailbase-js` both build JS packages. We've seen issues with
+-    // parallel installs in the past. Our current approach is to recommend installing workspace
+-    // JS deps upfront in combination with `--prefer-offline`. We used to use plain `--offline`,
+-    // however this adds an extra mandatory step when vendoring trailbase for framework use-cases.
+-    let args = if strict_offline {
+-      ["--dir", &path, "install", "--frozen-lockfile", "--offline"]
++  // Packagers such as Nixpkgs install JS deps before `cargo build`.
++  // Skip the extra workspace-wide install in that case.
++  if std::env::var_os("TRAILBASE_SKIP_PNPM_INSTALL").is_none() {
++    // Note that `--frozen-lockfile` and `-ignore-workspace` are practically exclusive
++    // Because ignoring the workspace one, will require to create a new lockfile.
++    let out_dir = std::env::var("OUT_DIR").unwrap();
++    let build_result = if out_dir.contains("target/package") {
++      // When we build cargo packages, we cannot rely on the workspace itself and prior installs.
++      pnpm_run(&["--dir", &path, "install", "--ignore-workspace"])
+     } else {
+-      [
+-        "--dir",
+-        &path,
+-        "install",
+-        "--prefer-frozen-lockfile",
+-        "--prefer-offline",
+-      ]
++      // `trailbase-assets` and `trailbase-js` both build JS packages. We've seen issues with
++      // parallel installs in the past. Our current approach is to recommend installing workspace
++      // JS deps upfront in combination with `--prefer-offline`. We used to use plain `--offline`,
++      // however this adds an extra mandatory step when vendoring trailbase for framework use-cases.
++      let args = if strict_offline {
++        ["--dir", &path, "install", "--frozen-lockfile", "--offline"]
++      } else {
++        [
++          "--dir",
++          &path,
++          "install",
++          "--prefer-frozen-lockfile",
++          "--prefer-offline",
++        ]
++      };
++      let build_result = pnpm_run(&args);
++      if build_result.is_err() {
++        error!(
++          "`pnpm {}` failed. Make sure to install all JS deps first using `pnpm install`",
++          args.join(" ")
++        )
++      }
++      build_result
+     };
+-    let build_result = pnpm_run(&args);
+-    if build_result.is_err() {
+-      error!(
+-        "`pnpm {}` failed. Make sure to install all JS deps first using `pnpm install`",
+-        args.join(" ")
+-      )
+-    }
+-    build_result
+-  };
+ 
+-  let _ = build_result?;
++    let _ = build_result?;
++  }
+ 
+   // Enable source maps for debug builds:
+   // let build_output = pnpm_run(&["--dir", &path, "build", "--sourcemap", "inline"]);
