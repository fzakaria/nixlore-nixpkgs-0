From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nushellPlugins.polars
Date: Mon, 27 Jul 2026 10:46:55 +0000
Message-ID: <546250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/546250
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

$ nix run github:nixos/nixpkgs/nixpkgs-unstable#nushellPlugins.polars                                                                                                                                           

### Can Hydra reproduce this build failure?

Hydra is currently rebuilding this package.

### Link to Hydra build job

https://hydra.nixos.org/build/339192849

### Relevant log output

```console
❌ /nix/store/nbv7px5a9lf3i5hva7rrmsnglc70rv71-nu_plugin_polars-0.114.1.drv^out
error: Cannot build '/nix/store/nbv7px5a9lf3i5hva7rrmsnglc70rv71-nu_plugin_polars-0.114.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/x8ff21ii2c45wmr2y94j8kknnfffxzag-nu_plugin_polars-0.114.1
       Last 25 log lines:
       >    Compiling vsimd v0.8.0
       >    Compiling cpufeatures v0.2.17
       >    Compiling streaming-iterator v0.1.9
       >    Compiling arrayvec v0.7.6
       >    Compiling alloc-no-stdlib v2.0.4
       >    Compiling time-core v0.1.8
       >    Compiling regex v1.12.3
       > error[E0512]: cannot transmute between types of different sizes, or dependently-sized types
       >   --> /build/nu_plugin_polars-0.114.1-vendor/source-registry-0/ethnum-1.5.2/src/error.rs:16:14
       >    |
       > 16 |     unsafe { mem::transmute(()) }
       >    |              ^^^^^^^^^^^^^^
       >    |
       >    = note: source type: `()` (0 bits)
       >    = note: target type: `TryFromIntError` (8 bits)
       >
       >    Compiling num-conv v0.2.0
       >    Compiling outref v0.5.2
       >    Compiling alloc-stdlib v0.2.2
       >    Compiling polars-compute v0.54.4
       >    Compiling base64-simd v0.8.0
       >    Compiling brotli-decompressor v5.0.0
       > For more information about this error, try `rustc --explain E0512`.
       > error: could not compile `ethnum` (lib) due to 1 previous error
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/nbv7px5a9lf3i5hva7rrmsnglc70rv71-nu_plugin_polars-0.114.1.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33.2-microsoft-standard-WSL2, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.19.1) 2.34.6`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

@JoaquinTrinanes 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/546250
