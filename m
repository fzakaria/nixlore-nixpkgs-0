From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mullvad: 2026.2 -> 2026.3, refactor and move to by-name
Date: Fri, 24 Jul 2026 09:09:37 +0000
Message-ID: <545163.patch.8dec3a1d935e@nixpkgs.nixlore.dev>
In-Reply-To: <545163@nixpkgs.nixlore.dev>
References: <545163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545163/commits/8dec3a1d935ecc7c7a9955de0d30ad936022977b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../networking/mullvad/default.nix            |   8 --
 .../applications/networking/mullvad/libwg.nix |  42 ------
 .../networking/mullvad/mullvad.nix            | 105 ---------------
 pkgs/by-name/mu/mullvad/package.nix           | 122 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 5 files changed, 122 insertions(+), 159 deletions(-)
 delete mode 100644 pkgs/applications/networking/mullvad/default.nix
 delete mode 100644 pkgs/applications/networking/mullvad/libwg.nix
 delete mode 100644 pkgs/applications/networking/mullvad/mullvad.nix
 create mode 100644 pkgs/by-name/mu/mullvad/package.nix

diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
deleted file mode 100644
index 625f0739883c..000000000000
--- a/pkgs/applications/networking/mullvad/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  lib,
-  newScope,
-}:
-lib.makeScope newScope (self: {
-  libwg = self.callPackage ./libwg.nix { };
-  mullvad = self.callPackage ./mullvad.nix { };
-})
diff --git a/pkgs/applications/networking/mullvad/libwg.nix b/pkgs/applications/networking/mullvad/libwg.nix
deleted file mode 100644
index c66f71cc7174..000000000000
--- a/pkgs/applications/networking/mullvad/libwg.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  mullvad,
-}:
-buildGoModule {
-  pname = "libwg";
-
-  inherit (mullvad)
-    version
-    src
-    ;
-
-  modRoot = "wireguard-go-rs/libwg";
-  proxyVendor = true;
-  vendorHash = "sha256-uzPtA9RBP5m8+18YBq+SEsgytDOWFCGPzucCzISSiLQ=";
-
-  # XXX: hack to make the ar archive go to the correct place
-  # This is necessary because passing `-o ...` to `ldflags` does not work
-  # (this doesn't get communicated everywhere in the chain, apparently, so
-  # `go` complains that it can't find an `a.out` file).
-  GOBIN = "${placeholder "out"}/lib";
-
-  subPackages = [ "." ];
-  ldflags = [
-    "-s"
-    "-w"
-    "-buildmode=c-archive"
-  ];
-  tags = [ "daita" ];
-
-  postInstall = ''
-    mv $out/lib/libwg{,.a}
-  '';
-
-  meta = {
-    description = "Tiny wrapper around wireguard-go";
-    homepage = "https://github.com/mullvad/mullvadvpn-app/tree/main/wireguard-go-rs/libwg";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ cole-h ];
-  };
-}
diff --git a/pkgs/applications/networking/mullvad/mullvad.nix b/pkgs/applications/networking/mullvad/mullvad.nix
deleted file mode 100644
index fd43186dc3c9..000000000000
--- a/pkgs/applications/networking/mullvad/mullvad.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  pkg-config,
-  protobuf,
-  makeWrapper,
-  git,
-  dbus,
-  libnftnl,
-  libmnl,
-  libwg,
-  darwin,
-  installShellFiles,
-  writeShellScriptBin,
-  versionCheckHook,
-}:
-let
-  # NOTE(cole-h): This is necessary because wireguard-go-rs executes go in its build.rs (whose goal
-  # is to  produce $OUT_DIR/libwg.a), and a mixed Rust-Go build is non-trivial (read: I didn't want
-  # to attempt it). So, we just fake the "go" binary and do what it would have done: put libwg.a
-  # under $OUT_DIR so that it can be linked against.
-  fakeGoCopyLibwg = writeShellScriptBin "go" ''
-    [ ! -e "$OUT_DIR"/libwg.a ] && cp ${libwg}/lib/libwg.a "$OUT_DIR"/libwg.a
-  '';
-in
-rustPlatform.buildRustPackage rec {
-  pname = "mullvad";
-  version = "2026.2";
-
-  src = fetchFromGitHub {
-    owner = "mullvad";
-    repo = "mullvadvpn-app";
-    tag = version;
-    fetchSubmodules = true;
-    hash = "sha256-8InCgT7HaM1npn03jEry7jr/JUGS2VNgC2FKpIZZiQw=";
-  };
-
-  cargoHash = "sha256-6SsEfCDJ/WipOk6m5CezRmjt8RT4cXAbicgKCOR161w=";
-
-  cargoBuildFlags = [
-    "-p mullvad-daemon --bin mullvad-daemon"
-    "-p mullvad-cli --bin mullvad"
-    "-p mullvad-setup --bin mullvad-setup"
-    "-p mullvad-problem-report --bin mullvad-problem-report"
-    "-p mullvad-exclude --bin mullvad-exclude"
-    "-p tunnel-obfuscation --bin tunnel-obfuscation"
-  ];
-
-  checkFlags = [
-    "--skip=version_check"
-    "--skip=config_resolver::test"
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    protobuf
-    makeWrapper
-    git
-    installShellFiles
-    fakeGoCopyLibwg
-  ];
-
-  buildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      dbus.dev
-      libnftnl
-      libmnl
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.libpcap
-    ];
-
-  postInstall = ''
-    compdir=$(mktemp -d)
-    for shell in bash zsh fish; do
-      $out/bin/mullvad shell-completions $shell $compdir
-    done
-    installShellCompletion --cmd mullvad \
-      --bash $compdir/mullvad.bash \
-      --zsh $compdir/_mullvad \
-      --fish $compdir/mullvad.fish
-  '';
-
-  __darwinAllowLocalNetworking = true;
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    inherit libwg;
-  };
-
-  meta = {
-    description = "Mullvad VPN command-line client tools";
-    homepage = "https://github.com/mullvad/mullvadvpn-app";
-    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${version}/CHANGELOG.md";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ cole-h ];
-    mainProgram = "mullvad";
-  };
-}
diff --git a/pkgs/by-name/mu/mullvad/package.nix b/pkgs/by-name/mu/mullvad/package.nix
new file mode 100644
index 000000000000..7af2cf1fe044
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad/package.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  darwin,
+  dbus,
+  git,
+  installShellFiles,
+  libmnl,
+  libnftnl,
+  pkg-config,
+  protobuf,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mullvad";
+  version = "2026.3";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "mullvad";
+    repo = "mullvadvpn-app";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-1Q+i7W0T0Qst5ziO9St6Pcg0GgHQC+NGtRNmyA3A33g=";
+  };
+
+  cargoHash = "sha256-zcZjjAPiIfkbU1nKhjdxyWP6PvkLEUCNYwFzIzRXArE=";
+
+  cargoBuildFlags =
+    let
+      makeTargets =
+        targets:
+        lib.flatten (
+          map (
+            attrOrStr:
+            let
+              target = attrOrStr.target or attrOrStr;
+              binary = attrOrStr.binary or attrOrStr;
+            in
+            [
+              "-p"
+              target
+              "--bin"
+              binary
+            ]
+          ) targets
+        );
+    in
+    makeTargets [
+      {
+        target = "mullvad-cli";
+        binary = "mullvad";
+      }
+      "mullvad-daemon"
+      "mullvad-setup"
+      "mullvad-problem-report"
+      "mullvad-exclude"
+      "tunnel-obfuscation"
+    ];
+
+  checkFlags = [
+    "--skip=version_check"
+    "--skip=config_resolver::test"
+  ];
+
+  nativeBuildInputs = [
+    git
+    installShellFiles
+    pkg-config
+    protobuf
+  ];
+
+  buildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      dbus.dev
+      libmnl
+      libnftnl
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      darwin.libpcap
+    ];
+
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    compdir=$(mktemp -d)
+    for shell in bash zsh fish; do
+      $out/bin/mullvad shell-completions $shell $compdir
+    done
+    installShellCompletion --cmd mullvad \
+      --bash $compdir/mullvad.bash \
+      --zsh $compdir/_mullvad \
+      --fish $compdir/mullvad.fish
+  '';
+
+  __darwinAllowLocalNetworking = true;
+
+  doInstallCheck = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  passthru.hasMullvadDaemon = true;
+
+  meta = {
+    description = "Mullvad VPN daemon and command-line interface";
+    longDescription = "**NOTE:** This package does not contain the Mullvad VPN graphical interface. The GUI to manage the Mullvad daemon is available on `pkgs.mullvad-vpn`.";
+    homepage = "https://mullvad.net/";
+    changelog = "https://github.com/mullvad/mullvadvpn-app/blob/${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      cole-h
+      jackr
+      sigmasquadron
+    ];
+    mainProgram = "mullvad";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3c0fc9e24f0..79f255ec1773 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7413,10 +7413,6 @@ with pkgs;
 
   moodle-utils = callPackage ../servers/web-apps/moodle/moodle-utils.nix { };
 
-  inherit (callPackage ../applications/networking/mullvad { })
-    mullvad
-    ;
-
   napalm =
     with python3Packages;
     toPythonApplication (
