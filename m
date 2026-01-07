From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix bazelDeps hash
Date: Wed, 07 Jan 2026 02:46:51 +0000
Message-ID: <475668.c3717112434@nixpkgs.nixlore.dev>
In-Reply-To: <475668@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668#issuecomment-3717112434
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475668
- Attribute: `bazel_7.bazelDeps`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --expr 'with import /tmp/nix-shell.08ckzM/.tmpGYRFuK/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; bazel_7.bazelDeps.src' (+ --check if cached)`
- **Status**: Exit Code: 0

src Build Logs
```
/nix/store/0fi0q1mqrzkvg9ljb1njrdy0yj3azzwk-bazel-7.6.0-dist.zip

--- Running --check to verify FOD ---
checking outputs of '/nix/store/xpvic0p8nkn8m0kr58jaq9p93b7ff8zl-bazel-7.6.0-dist.zip.drv'...
structuredAttrs is enabled

trying https://github.com/bazelbuild/bazel/releases/download/7.6.0/bazel-7.6.0-dist.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 266.1M 100 266.1M   0     0 51208k     0   0:00:05  0:00:05 --:--:-- 55440k
/nix/store/0fi0q1mqrzkvg9ljb1njrdy0yj3azzwk-bazel-7.6.0-dist.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.08ckzM/.tmpGYRFuK/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bazel_7.bazelDeps' (+ --rebuild if cached)`
- **Status**: Exit Code: 0

Package Build Logs
```

--- Running --rebuild to verify cached package ---
checking outputs of '/nix/store/w390b2rp83idp20g9rn7426dcvc9vxmp-bazelDeps.drv'...
bazelDeps> Running phase: unpackPhase
bazelDeps> unpacking source archive /nix/store/0fi0q1mqrzkvg9ljb1njrdy0yj3azzwk-bazel-7.6.0-dist.zip
bazelDeps> source root is .
bazelDeps> Running phase: patchPhase
bazelDeps> applying patch /nix/store/jghsrq93v25j6d6zkizx8ilbzpc544ac-test_source_sort.patch
bazelDeps> patching file src/test/shell/bazel/list_source_repository.bzl
bazelDeps> Running phase: updateAutotoolsGnuConfigScriptsPhase
bazelDeps> Running phase: configurePhase
bazelDeps> Running phase: buildPhase
bazelDeps> Extracting Bazel installation...
bazelDeps> Starting local Bazel server and connecting to it...
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps> DEBUG: /build/tmp.MHmTM7U8JF/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/rules_jvm_external~/private/extensions/maven.bzl:146:14: The maven repository 'maven' is used in two different bazel modules, originally in 'bazel' and now in 'protobuf'
bazelDeps>  no actions running
bazelDeps> <root> (bazel@_)
bazelDeps> 
bazelDeps> Computing main repo mapping:
bazelDeps> Loading:
bazelDeps> Loading: 0 packages loaded
bazelDeps> Analyzing: target //src:bazel_nojdk (1 packages loaded, 0 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (143 packages loaded, 647 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (144 packages loaded, 661 targets configured)
bazelDeps> DEBUG: /build/tmp.MHmTM7U8JF/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/rules_jvm_external~/coursier.bzl:721:18: Found duplicate artifact versions
bazelDeps>     com.google.code.gson:gson has multiple versions 2.9.0, 2.8.9
bazelDeps>     com.google.errorprone:error_prone_annotations has multiple versions 2.36.0, 2.3.2
bazelDeps>     com.google.truth:truth has multiple versions 1.1.3, 1.1.2
bazelDeps>     org.mockito:mockito-core has multiple versions 5.4.0, 4.3.1
bazelDeps> Please remove duplicate artifacts from the artifact list so you do not get unexpected artifact versions
bazelDeps> Analyzing: target //src:bazel_nojdk (363 packages loaded, 8270 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (414 packages loaded, 8784 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (490 packages loaded, 9821 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10456 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10456 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10456 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (504 packages loaded, 11272 targets configured)
bazelDeps> INFO: Analyzed target //src:bazel_nojdk (504 packages loaded, 11642 targets configured).
bazelDeps> INFO: Found 1 target...
bazelDeps> INFO: Elapsed time: 10.301s, Critical Path: 0.00s
bazelDeps> INFO: 0 processes.
bazelDeps> INFO: Build completed successfully, 0 total actions
bazelDeps> INFO: Vendoring dependencies for targets...
bazelDeps> INFO: All external dependencies for the requested targets vendored successfully.
bazelDeps> Running phase: installPhase

```
