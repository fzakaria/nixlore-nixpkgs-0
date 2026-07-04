From: "LucasOe" <LucasOe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-devedition-unwrapped: Enabling `nixpkgs.config.cudaSupport = true` causes Firefox to rebuild from source
Date: Sat, 04 Jul 2026 04:49:16 +0000
Message-ID: <538303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538303
X-GitHub-Login: LucasOe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Enabling `nixpkgs.config.cudaSupport = true;` causes `firefox-devedition-unwrapped` to rebuild from source instead of substituting from Hydra.

Overriding `onnxruntime` and `openvino` to disable CUDA support for `opencv` restores the Hydra-compatible Firefox derivation:
```nix
firefox-devedition-unwrapped =
  prev.firefox-devedition-unwrapped.override {
    onnxruntime = prev.onnxruntime.override {
      cudaSupport = false;
      openvino = prev.openvino.override {
        opencv = prev.opencv.override {
          enableCuda = false;
        };
      };
    };
  };
```

### Steps to reproduce

1. Enable CUDA globally: `nixpkgs.config.cudaSupport = true;`
2. Configure Firefox normally (or even with the `onnxruntime` override shown above)
3. Build Firefox or rebuild the system
4. Firefox is rebuilt from source instead of being substituted from Hydra

### Expected behaviour

Enabling `nixpkgs.config.cudaSupport = true` should not require rebuilding Firefox from source.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

**AI disclaimer:** I used ChatGPT to help with the investigation and writing this report. The reproduction steps, derivation comparisons, and workaround were all verified manually on my system.

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.18.37, NixOS, 26.11 (Zokor), 26.11.20260702.6517942`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.34.7`
- nixpkgs: `/nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source`

### Notify maintainers

@booxter @mweinelt @jopejoe1 @rhendric @puffnfresh @ck3d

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538303
