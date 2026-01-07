From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_7: fix bazelDeps hash
Date: Wed, 07 Jan 2026 01:27:55 +0000
Message-ID: <475668.c3716958799@nixpkgs.nixlore.dev>
In-Reply-To: <475668@nixpkgs.nixlore.dev>
References: <475668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475668#issuecomment-3716958799
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## srcbot: Source verification passed

- PR: #475668
- Attribute: `bazel_7.bazelDeps`
- System: `x86_64-linux`

### Step 1: Build `.src`

- **Command**: `nix-build --no-out-link --substituters '' --expr 'with import /tmp/nix-shell.69viLy/.tmpoJGd3m/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }; bazel_7.bazelDeps.src'`
- **Status**: Exit Code: 0

src Build Logs
```
this derivation will be built:
  /nix/store/xpvic0p8nkn8m0kr58jaq9p93b7ff8zl-bazel-7.6.0-dist.zip.drv
building '/nix/store/xpvic0p8nkn8m0kr58jaq9p93b7ff8zl-bazel-7.6.0-dist.zip.drv'...
structuredAttrs is enabled

trying https://github.com/bazelbuild/bazel/releases/download/7.6.0/bazel-7.6.0-dist.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0   0     0   0     0     0     0  --:--:-- --:--:-- --:--:--     0
100 266.1M 100 266.1M   0     0 35074k     0   0:00:07  0:00:07 --:--:-- 37576k
/nix/store/0fi0q1mqrzkvg9ljb1njrdy0yj3azzwk-bazel-7.6.0-dist.zip

```
### Step 2: Build Package

- **Command**: `nix build --print-build-logs --no-link --impure --expr '(import /tmp/nix-shell.69viLy/.tmpoJGd3m/nixpkgs { system = "x86_64-linux"; config = { allowUnfree = true; }; }).bazel_7.bazelDeps'`
- **Status**: Exit Code: 0

Package Build Logs
```
this derivation will be built:
  /nix/store/w390b2rp83idp20g9rn7426dcvc9vxmp-bazelDeps.drv
building '/nix/store/w390b2rp83idp20g9rn7426dcvc9vxmp-bazelDeps.drv'...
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
bazelDeps> ... still trying to connect to local Bazel server (51) after 10 seconds ...
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps> DEBUG: /build/tmp.wKnQMjydiM/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/rules_jvm_external~/private/extensions/maven.bzl:146:14: The maven repository 'maven' is used in two different bazel modules, originally in 'bazel' and now in 'protobuf'
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps>  no actions running
bazelDeps> <root> (bazel@_)
bazelDeps> 
bazelDeps> Computing main repo mapping:
bazelDeps> Computing main repo mapping:
bazelDeps> Loading:
bazelDeps> Loading: 0 packages loaded
bazelDeps> Analyzing: target //src:bazel_nojdk (1 packages loaded)
bazelDeps> Analyzing: target //src:bazel_nojdk (1 packages loaded, 0 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (6 packages loaded, 10 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (143 packages loaded, 647 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (144 packages loaded, 661 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (144 packages loaded, 661 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (144 packages loaded, 661 targets configured)
bazelDeps> DEBUG: /build/tmp.wKnQMjydiM/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/external/rules_jvm_external~/coursier.bzl:721:18: Found duplicate artifact versions
bazelDeps>     com.google.code.gson:gson has multiple versions 2.9.0, 2.8.9
bazelDeps>     com.google.errorprone:error_prone_annotations has multiple versions 2.36.0, 2.3.2
bazelDeps>     com.google.truth:truth has multiple versions 1.1.3, 1.1.2
bazelDeps>     org.mockito:mockito-core has multiple versions 5.4.0, 4.3.1
bazelDeps> Please remove duplicate artifacts from the artifact list so you do not get unexpected artifact versions
bazelDeps> Analyzing: target //src:bazel_nojdk (278 packages loaded, 2798 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (362 packages loaded, 8149 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (373 packages loaded, 8561 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (414 packages loaded, 8779 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (457 packages loaded, 9051 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (492 packages loaded, 9153 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (501 packages loaded, 10011 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10366 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10414 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10456 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (503 packages loaded, 10456 targets configured)
bazelDeps> Analyzing: target //src:bazel_nojdk (504 packages loaded, 11133 targets configured)
bazelDeps> INFO: Analyzed target //src:bazel_nojdk (504 packages loaded, 11642 targets configured).
bazelDeps>  no actions running
bazelDeps> INFO: Found 1 target...
bazelDeps> INFO: Elapsed time: 32.671s, Critical Path: 0.00s
bazelDeps> INFO: 0 processes.
bazelDeps> INFO: Build completed successfully, 0 total actions
bazelDeps> INFO: Vendoring dependencies for targets...
bazelDeps> INFO: All external dependencies for the requested targets vendored successfully.
bazelDeps> buildPhase completed in 1 minutes 19 seconds
bazelDeps> Running phase: installPhase

```
