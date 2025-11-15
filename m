From: "durable-vest" <durable-vest@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: manim
Date: Sat, 15 Nov 2025 23:18:20 +0000
Message-ID: <462075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462075
X-GitHub-Login: durable-vest
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Run `nix-shell -p manim`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313186730

### Relevant log output

```console
src/av/format.c: In function ‘__pyx_pf_2av_6format_15ContainerFormat___cinit__’:
src/av/format.c:3129:24: warning: assignment discards ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
 3129 |     __pyx_v_self->iptr = av_find_input_format(__pyx_t_4);
      |                        ^
src/av/format.c:3166:24: warning: assignment discards ‘const’ qualifier from pointer target type [-Wdiscarded-qualifiers]
 3166 |     __pyx_v_self->optr = av_guess_format(__pyx_t_5, NULL, NULL);
      |                        ^
src/av/format.c: In function ‘__pyx_pymod_exec_format’:
src/av/format.c:5663:49: error: ‘AVFMT_ALLOW_FLUSH’ undeclared (first use in this function)
 5663 |   __pyx_t_4 = __Pyx_PyLong_From___pyx_anon_enum(AVFMT_ALLOW_FLUSH); if (unlikely(!__pyx_t_4)) __PYX_ERR(0, 37, __pyx_L1_error)
      |                                                 ^~~~~~~~~~~~~~~~~
src/av/format.c:5663:49: note: each undeclared identifier is reported only once for each function it appears in
error: command '/nix/store/ag7fc58qzff4j1sgd7v98irhcr6vcg8v-gcc-wrapper-14.3.0/bin/gcc' failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel
```

### Additional context

Build failure is in `python3.13-av-13.1.0`, which is an override of nixpkgs' `python3.13-av` with an earlier version. https://github.com/NixOS/nixpkgs/blob/1d4c88323ac36805d09657d13a5273aea1b34f0c/pkgs/development/python-modules/manim/default.nix#L186-L195

Thank you for your hard work.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251112.c5ae371`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/c9asdiqw1rf5qwdjz26f57hp68ppb8fc-source`

### Notify maintainers

@osbm 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462075
