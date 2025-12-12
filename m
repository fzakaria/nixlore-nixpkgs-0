From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ollama-rocm: `bench` executable segfaults.
Date: Fri, 12 Dec 2025 16:06:43 +0000
Message-ID: <470179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470179
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The ollama-rocm package has a `bin/bench` executable in the output. Running this just crashes:

```sh
% strace result/bin/bench 
execve("result/bin/bench", ["result/bin/bench"], 0x7ffde19c66a0 /* 74 vars */) = 0
brk(NULL)                               = 0xae5000
mmap(NULL, 8192, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7fa3f2e7c000
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_ACCERR, si_addr=0x4002a8} ---
+++ killed by SIGSEGV (core dumped) +++
zsh: segmentation fault (core dumped)  strace result/bin/bench
```

### Steps to reproduce

```sh
nix-build -A ollama-rocm
result/bin/bench`
```

### Expected behaviour

Executable doesn't exist or works.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

This executable seems to work (I can get output) in the -cpu and -vulkan variants.

On a related note I'm not sure if these should be exported, especially with such a generic name. Maybe it should be called `ollama-bench`? There is also a `runner` executable. I would guess this is the underlying runner. But it also likely shouldn't be "exported" in the bin folder when ollama is installed or it should have a more.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.0, NixOS, 26.05 (Yarara), 26.05pre908783.addf7cf5f383`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/83wlwxh0xhgml27qz44w1m94lhyn5606-nixos/nixos`



### Notify maintainers

@abysssol @dit7ya @prusnak 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/470179
