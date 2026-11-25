From: "Ruchuee" <Ruchuee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: obs-studio: NVENC encoders missing in the default (cached) package
Date: Wed, 25 Nov 2026 17:47:30 +0000
Message-ID: <593181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593181
X-GitHub-Login: Ruchuee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

When using the default `obs-studio` package (from cache.nixos.org), OBS doesn't list any NVENC encoders on NVIDIA. I did not set `cudaSupport`. 

When I was experimenting, I noticed that OBS runs what seems like a probe program (`bin/obs-nvenc-test`, which wraps `bin/.obs-nvenc-test-wrapped`), but the probe can't load `libnvidia-encode.so.1` because there is no `/run/opengl-driver/lib` in its `RUNPATH`

It seems like the `postFixup` runs `addDriverRunpath` on `$out/lib/lib*.so` and `$out/lib/obs-plugins/*.so`, but it does not run it on the probe.  

The `autoAddDriverRunpath` hook would cover the probe too, however this is only added when `cudaSupport` is set. So `obs-nvenc.so` gets the driver path, while the probe it launches does not. 

This is the same symptom as #382666. That issue was closed by #383402, but that PR adds `autoAddDriverRunpath` only under `cudaSupport`, so the default package has had no NVENC since 31.0.1.


### Steps to reproduce

1. On NixOS with the NVIDIA driver, install `obs-studio` from nixpkgs - no overrides or flags.
2. Start OBS and open Settings -> Output -> Video Encoder, you can see that only software encoders are listed.


### Minimal reproducer

```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f";

  outputs =
    { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      packages.${system}.default = pkgs.obs-studio;
    };
}
```

### Expected behaviour

The default package detects NVENC like it did before 31.0.1. The probe that is run should get the same driver runpath that `obs-nvenc.so` gets.


### Screenshots

_No response_

### Relevant log output

```console
[NVENC] Test process failed: nvenc_lib
```

### Additional context

Building with `cudaSupport` fixes it, since it adds `autoAddDriverRunpath` and the probe then reports `nvenc_supported=true` (on RTX 4080, driver 615.78.08), but it changes the derivation, so it isn't on cache.nixos.org. Every NVIDIA user who wants NVENC has to compile OBS locally. The flag itself adds no CUDA libraries, only adds the hook.

When searching for already open issues I found earlier attempts at this: #551599, #556179 (both closed).

Either add `addDriverRunpath $out/bin/.obs-nvenc-test-wrapped` to the Linux part of `postFixup`, or add `autoAddDriverRunpath` on Linux unconditionally instead of only under cudaSupport.


### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 7.3.5, NixOS, 26.11 (Zokor), 26.11.20261121.2786a2a`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- nixpkgs: `/nix/store/qbr8hmkwvspln5nbs1qch660cfba6a1z-source`

### Notify maintainers

@jb55 @materusPL @fpletz

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/593181
