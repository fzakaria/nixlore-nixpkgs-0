From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mole-cleaner: general improvements to derivation
Date: Thu, 08 Oct 2026 00:24:03 +0000
Message-ID: <571553.patch.84b9b0fef873@nixpkgs.nixlore.dev>
In-Reply-To: <571553@nixpkgs.nixlore.dev>
References: <571553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571553/commits/84b9b0fef873461c9bcff7f91c7287fdb1da1c32
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `writeShellScriptBin` for `duForTests` which allows us to then use `nativeCheckInputs`, instead of overwriting the `checkPhase`. Accordingly, we can use `checkFlags` to skip tests.
- Add `CGO_ENABLED=0` and `LDFLAGS=-s -w` matching upstream.
- Add bash to `buildInputs` to actually patch shebangs in scripts. The manual `patchShebangs` call in the `installPhase` isn't necessary, since `patchShebangs` is automatically called on executable scripts.
- Install shell completions
- Remove custom `buildPhase`. Adapt the source path of the `analyze` and `status` binaries in the `installPhase` accordingly.
- Remove custom `installCheckPhase`.
- Remove unnecessary `versionCheckProgramArg`.
- use `--prefix PATH` in `makeWrapper` to add runtime deps instead of manual export.
---
 pkgs/by-name/mo/mole-cleaner/package.nix | 114 ++++++++++++-----------
 1 file changed, 62 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/mo/mole-cleaner/package.nix b/pkgs/by-name/mo/mole-cleaner/package.nix
index 0096d857e595..204c6f346b90 100644
--- a/pkgs/by-name/mo/mole-cleaner/package.nix
+++ b/pkgs/by-name/mo/mole-cleaner/package.nix
@@ -1,19 +1,21 @@
 {
   lib,
+  stdenv,
   buildGoModule,
-  fetchFromGitHub,
-  makeWrapper,
+  bash,
   coreutils,
-  gawk,
   fd,
+  fetchFromGitHub,
+  installShellFiles,
+  makeWrapper,
   nix-update-script,
   versionCheckHook,
   writableTmpDirAsHomeHook,
-  writeShellScript,
+  writeShellScriptBin,
 }:
 
 let
-  duForTests = writeShellScript "mole-cleaner-du-for-tests" ''
+  duForTests = writeShellScriptBin "du" ''
     args=()
     while (( $# > 0 )); do
       case "$1" in
@@ -46,23 +48,47 @@ buildGoModule (finalAttrs: {
 
   __structuredAttrs = true;
 
+  env.CGO_ENABLED = 0;
+
+  postPatch = ''
+    # The cancellation test stub blocks on `tail`, unreachable at /usr/bin
+    # inside the Darwin sandbox. PATH resolves the stdenv coreutils one.
+    substituteInPlace cmd/analyze/analyze_test.go \
+      --replace-fail '/usr/bin/tail' 'tail'
+
+    substituteInPlace mole \
+      --replace-fail '/bin/pwd' 'pwd' \
+      --replace-fail 'update_message="$(read_update_message_cache "$msg_cache")"' 'update_message=""'
+  '';
+
+  buildInputs = [
+    bash
+  ];
+
   nativeBuildInputs = [
+    installShellFiles
     makeWrapper
   ];
 
-  nativeInstallCheckInputs = [
-    versionCheckHook
-    writableTmpDirAsHomeHook
-    coreutils
-    gawk
+  ldflags = [
+    "-s"
+    "-w"
   ];
 
-  buildPhase = ''
-    runHook preBuild
-    go build -p "$NIX_BUILD_CORES" -o analyze ./cmd/analyze
-    go build -p "$NIX_BUILD_CORES" -o status ./cmd/status
-    runHook postBuild
-  '';
+  nativeCheckInputs = [
+    duForTests
+  ];
+
+  # No usable ps in the build sandbox: /usr/bin is not mounted and nixpkgs'
+  # ps (adv_cmds) lacks entitlements, so %mem/rss are empty for foreign
+  # processes and exit 1. Upstream CI runs these against the system ps.
+  #
+  # No /Users in the build sandbox either: account-root protection compares a
+  # path's parent against an existing /Users directory, so that assertion
+  # cannot hold while sandboxed.
+  checkFlags = [
+    "-skip=AcceptsCurrentDarwinOutput|CollectProcessesUnderCommaLocale|TestValidateTrashTargetRejectsCriticalRoots"
+  ];
 
   installPhase = ''
     runHook preInstall
@@ -70,18 +96,17 @@ buildGoModule (finalAttrs: {
     install -Dm755 mole $out/libexec/mole/mole
     cp -r bin lib $out/libexec/mole/
 
-    install -Dm755 analyze $out/libexec/mole/bin/analyze-go
-    install -Dm755 status $out/libexec/mole/bin/status-go
-
-    patchShebangs $out/libexec/mole
-
-    substituteInPlace $out/libexec/mole/mole \
-      --replace-fail 'update_message="$(read_update_message_cache "$msg_cache")"' 'update_message=""'
-
-    mkdir -p $out/libexec/mole/nix-bin
-    ln -s ${lib.getExe' coreutils "timeout"} $out/libexec/mole/nix-bin/timeout
+    install -Dm755 $GOPATH/bin/analyze $out/libexec/mole/bin/analyze-go
+    install -Dm755 $GOPATH/bin/status $out/libexec/mole/bin/status-go
 
     makeWrapper $out/libexec/mole/mole $out/bin/mo \
+     --prefix PATH : '/bin' \
+     --prefix PATH : '/usr/bin' \
+     --prefix PATH : ${
+       lib.makeBinPath [
+         fd
+       ]
+     } \
       --run '
         case "$1" in
           update|remove)
@@ -89,41 +114,26 @@ buildGoModule (finalAttrs: {
             exit 1
             ;;
         esac
-        export PATH=${
-          lib.makeBinPath [
-            fd
-          ]
-        }:'"$out"'/libexec/mole/nix-bin:/usr/bin:/bin:''${PATH}
-      '
+        '
 
     runHook postInstall
   '';
 
-  checkPhase = ''
-    runHook preCheck
-    # Keep buildGoModule's test behavior: tests can rely on their source paths.
-    export GOFLAGS="''${GOFLAGS//-trimpath/}"
-    mkdir -p "$TMPDIR/mole-test-bin"
-    ln -s ${duForTests} "$TMPDIR/mole-test-bin/du"
-    # No usable ps in the build sandbox: /usr/bin is not mounted and nixpkgs'
-    # ps (adv_cmds) lacks entitlements, so %mem/rss are empty for foreign
-    # processes and exit 1. Upstream CI runs these against the system ps.
-    PATH="$TMPDIR/mole-test-bin:$PATH" go test \
-      -skip='AcceptsCurrentDarwinOutput|CollectProcessesUnderCommaLocale' ./...
-    runHook postCheck
+  postFixup = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd mo \
+      --bash <($out/bin/mo completion bash) \
+      --fish <($out/bin/mo completion fish) \
+      --zsh <($out/bin/mo completion zsh)
   '';
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
   doInstallCheck = true;
   versionCheckKeepEnvironment = "HOME PATH";
   versionCheckProgram = "${placeholder "out"}/bin/mo";
-  versionCheckProgramArg = "--version";
-  installCheckPhase = ''
-    runHook preInstallCheck
-    $out/bin/mo --help > /dev/null
-    test -w "$HOME"
-    test ! -e $out/bin/mole
-    runHook postInstallCheck
-  '';
 
   passthru.updateScript = nix-update-script {
     extraArgs = [ "--version-regex=^V(.*)$" ];
