From: "x-delfino" <x-delfino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manifold: build failures on aarch64-darwin due to failing tests
Date: Tue, 26 May 2026 20:54:19 +0000
Message-ID: <524585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524585
X-GitHub-Login: x-delfino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`manifold` builds on `aarch64-darwin` look to be broken on unstable at the moment. `manifold` was recently updated in #523248. However the updated version of `manifold` has some test which are failing with `CXXFLAGS="-D_LIBCPP_HARDENING_MODE=_LIBCPP_HARDENING_MODE_FAST"`. I believe that's the cause of the test failures through nix

### Steps to reproduce

`nix build nixpkgs#manifold`

### Expected behaviour

manifold to build successfully

### Screenshots

_No response_

### Relevant log output

```console
error: Cannot build '/nix/store/drj4lymgsn9r3pyydldgn3avp7c1aaf2-manifold-3.5.0.drv'.
       Reason: builder failed with exit code 133.
       Output paths:
         /nix/store/23b1cfq173a287rlwz3bbgqcmydkjp5m-manifold-3.5.0
       Last 25 log lines:
       > [       OK ] Manifold.ErrorPropagationSetProperties (0 ms)
       > [ RUN      ] Manifold.ErrorPropagationCalculateCurvature
       > [       OK ] Manifold.ErrorPropagationCalculateCurvature (0 ms)
       > [ RUN      ] Manifold.ErrorPropagationCalculateNormals
       > [       OK ] Manifold.ErrorPropagationCalculateNormals (0 ms)
       > [ RUN      ] Manifold.NormalsCavity
       > [       OK ] Manifold.NormalsCavity (0 ms)
       > [ RUN      ] Manifold.NormalsRotateBeforeCalc
       > [       OK ] Manifold.NormalsRotateBeforeCalc (0 ms)
       > [ RUN      ] Manifold.NormalsRotateAfterCalc
       > [       OK ] Manifold.NormalsRotateAfterCalc (0 ms)
       > [ RUN      ] Manifold.NormalsAutoSubstitute
       > [       OK ] Manifold.NormalsAutoSubstitute (0 ms)
       > [ RUN      ] Manifold.NormalsRoundTrip
       > [       OK ] Manifold.NormalsRoundTrip (1 ms)
       > [ RUN      ] Manifold.NormalsRefinePreserved
       > [       OK ] Manifold.NormalsRefinePreserved (0 ms)
       > [ RUN      ] Manifold.NormalsSmoothByNormalsNoArg
       > [       OK ] Manifold.NormalsSmoothByNormalsNoArg (0 ms)
       > [ RUN      ] Manifold.NormalsNonStandardSlotNotRecorded
       > [       OK ] Manifold.NormalsNonStandardSlotNotRecorded (0 ms)
       > [ RUN      ] Manifold.NormalsSharedPropVertMixedFlagsUndefined
       > [       OK ] Manifold.NormalsSharedPropVertMixedFlagsUndefined (0 ms)
       > [ RUN      ] Manifold.GetNormalLegacyContract
       > /nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 1773: 47813 Trace/BPT trap: 5          test/manifold_test --gtest_filter=-''
       For full logs, run:
         nix log /nix/store/drj4lymgsn9r3pyydldgn3avp7c1aaf2-manifold-3.5.0.drv
```

### Additional context

 I discovered this when trying to build `openscad-unstable` which depends on this library

I've opened issue https://github.com/elalish/manifold/issues/1735 so it can hopefully be fixed upstream

I'm able to work around this by skipping those specific checks with an overlay. Looks to be working fine and `manifold` and `openscad-unstable` are building successfully

```
      nixpkgs.overlays = [
        (final: prev: {
          manifold = prev.manifold.overrideAttrs (old: {
            checkPhase = ''
              runHook preCheck
              test/manifold_test --gtest_filter=-Manifold.GetNormalLegacyContract:Boolean.Normals:BooleanComplex.InterpolatedNormals
              runHook postCheck
            '';
          });
        })
      ];
```

Not sure what the most appropriate fix in nixpkgs would be, whether it's worth skipping the tests for now, trying to patch it, or waiting for upstream fix?

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.5.0, macOS 26.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.7+1`
 - nixpkgs: `/nix/store/0iprnlsgyf6kv98rvfjpxr60xqn42hsw-source`

### Are you using nix-darwin?

Yes, I am using nix-darwin.

### Notify maintainers

@hzeller @pca006132 @pbsds 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+darwin%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/524585
