From: "BergCyrill" <BergCyrill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?kubernetes-helm:_build_fails_on_Darwin_=E2=80=94_preCheck_patch?= =?utf-8?q?es_test_files_at_cmd/helm/_that_moved_to_pkg/cmd/_in_4.2.0?=
Date: Tue, 16 Jun 2026 09:42:35 +0000
Message-ID: <532255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532255
X-GitHub-Login: BergCyrill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

  Building `kubernetes-helm` (4.2.0) from source on **Darwin** fails in `checkPhase`. The Darwin-only `preCheck` block patches several test files under `cmd/helm/`, but in Helm 4 those test files were relocated to `pkg/cmd/`. `substituteInPlace … --replace-fail` then aborts on the first missing file:

  ```
  Running phase: checkPhase
  substitute(): ERROR: file 'cmd/helm/dependency_build_test.go' does not exist
  ```

  The offending block is the `lib.optionalString stdenv.hostPlatform.isDarwin` section in [`pkgs/applications/networking/cluster/helm/default.nix#L73`](https://github.com/NixOS/nixpkgs/blob/9ae611a455b90cf061d8f332b977e387bda8e1ca/pkgs/applications/networking/cluster/helm/default.nix#L73):

  ```nix
  substituteInPlace cmd/helm/dependency_build_test.go  ...   # now pkg/cmd/dependency_build_test.go
  substituteInPlace cmd/helm/dependency_update_test.go ...   # now pkg/cmd/dependency_update_test.go
  substituteInPlace cmd/helm/install_test.go           ...   # now pkg/cmd/install_test.go
  substituteInPlace cmd/helm/pull_test.go              ...   # now pkg/cmd/pull_test.go
  ```

  In the v4.2.0 source, `cmd/helm/` contains only `helm.go` and `helm_test.go`; the rest moved to `pkg/cmd/`. The non-Darwin substitutions already use the new layout (`pkg/cmd/version_test.go`, `pkg/cmd/plugin_test.go`) and `cmd/helm/helm_test.go` is still valid — only the four Darwin-only paths were missed during the Helm 3 → 4 migration.
That makes the breakage **Darwin-specific**, so Hydra's Linux build is green and the package is never substituted for `aarch64-darwin`; consumers build it locally and it fails deterministically.

  ### Steps To Reproduce

  On any Darwin host:

  ```
  nix build github:NixOS/nixpkgs/9ae611a455b90cf061d8f332b977e387bda8e1ca#kubernetes-helm
  ```

  Build fails at `checkPhase` with the `substitute(): ERROR` above.

  ### Expected behavior

  `kubernetes-helm` builds on Darwin.

  ### Proposed fix

  Update the four paths in the `isDarwin` block from `cmd/helm/` to `pkg/cmd/`:

  ```nix
  substituteInPlace pkg/cmd/dependency_build_test.go \
    --replace-fail "TestDependencyBuildCmd" "SkipDependencyBuildCmd"
  substituteInPlace pkg/cmd/dependency_update_test.go \
    --replace-fail "TestDependencyUpdateCmd" "SkipDependencyUpdateCmd"
  substituteInPlace pkg/cmd/install_test.go \
    --replace-fail "TestInstall" "SkipInstall"
  substituteInPlace pkg/cmd/pull_test.go \
    --replace-fail "TestPullCmd" "SkipPullCmd" \
    --replace-fail "TestPullWithCredentialsCmd" "SkipPullWithCredentialsCmd"
  ```

  Verified locally on `aarch64-darwin`: with these paths corrected (and, as a cross-check, with `doCheck = false`) the package builds and produces a working `helm`.

  ### Metadata

  - nixpkgs revision: `9ae611a455b90cf061d8f332b977e387bda8e1ca`
  - system: `aarch64-darwin`
  - Nix: `2.34.7`
  - macOS: Darwin 25.5.0

  (Generate your own with `nix-shell -p nix-info --run "nix-info -m"`.)

  ### Notify maintainers

  cc @rlupton20 @edude03 @saschagrunert @Frostman @Chili-Man @techknowlogick

---
GitHub: https://github.com/NixOS/nixpkgs/issues/532255
