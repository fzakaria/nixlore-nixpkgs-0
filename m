From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `rerun` (and thus `python3Packages.rerun-sdk`)
Date: Thu, 31 Jul 2025 17:47:34 +0000
Message-ID: <429905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429905
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

`nix-build -A rerun`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/eval/1817270?filter=rerun&compare=1817201&full=

### Relevant log output

```console
> Web viewer .wasm built in 117.3s
       >
       > Generating JS bindings for wasm…
       > Error: Failed to run wasm-bindgen: cannot import from modules (`env`) with `--no-modules`. This is often because some dependency is calling `std::time::Instant::now()` or similar. You can try diagnosing this with:
       > wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg '"env"'
       > wasm2wat /build/source/target_wasm/wasm32-unknown-unknown/web-release/re_viewer.wasm | rg 'call .now\b' -B 20
       >
       > You can also try https://rustwasm.github.io/twiggy/usage/command-line-interface/paths.html#twiggy-paths
```

### Additional context

First broken in #426899
Last good version was 0.23.4 in #429359 

The error message comes from https://github.com/rerun-io/rerun/blob/762a555078bb1db66c5257bb4b1fe1fef13617cf/crates/build/re_dev_tools/src/build_web_viewer/lib.rs#L184

The `preBuild` script at is based on https://github.com/rerun-io/rerun/blame/dd025f1384f9944d785d0fb75ca4ca1cd1792f17/pixi.toml#L198C72-L198C187
That line has subsequently changed: https://github.com/rerun-io/rerun/blame/762a555078bb1db66c5257bb4b1fe1fef13617cf/pixi.toml#L221

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.39, NixOS, 25.11 (Xantusia), 25.11.20250719.c87b95e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-23.05"`
 - channels(sec): `""`
 - nixpkgs: `/nix/store/182c2qj20sfspzxcshd6p051qdx3mx5j-source`

### Notify maintainers

@SomeoneSerge 
@RobWalt 
@GaetanLepage (last change)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429905
