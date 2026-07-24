From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg: `withCudaLLVM` leaks Clang into the runtime closure
Date: Fri, 24 Jul 2026 10:35:20 +0000
Message-ID: <545194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545194
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When updating my system to the latest nixpkgs-unstable release, I noticed that a suspicious 1.5 GiB Clang dependency had been added to my system closure.

While investigating it, I found that ffmpeg was the culprit. The relevant `nix why-depends` chain is:

```text
nixos-system
└── system-path
    └── firefox
        └── ffmpeg-7.1.5-lib
            └── lib/libavcodec.so
                └── --nvcc=/nix/store/...-clang-21.1.8/bin/clang
```

`ffmpeg` embeds its configure flags in `libavcodec.so`. With `withCudaLLVM`, the following option is passed:

```nix
"--nvcc=${lib.getExe buildPackages.clang.cc}"
```

The regression seems to have been introduced by #537844.

### Steps to reproduce

```shell
nix why-depends --precise \
  'nixpkgs#ffmpeg-headless^lib' \
  'nixpkgs#llvmPackages.clang-unwrapped'
```

### Expected behaviour

Clang is needed at build time but should not remain in FFmpeg’s runtime closure.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Probably adding the appropriate reference to `toStrip` would fix the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260723.e2587ca`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/llgwlxshmy0ifvxh7f8wq53vk5x7vd13-source`

### Notify maintainers

@Atemu @jopejoe1 @emilazy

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
GitHub: https://github.com/NixOS/nixpkgs/issues/545194
