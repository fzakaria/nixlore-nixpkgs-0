From: "axelkar" <axelkar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: trunk (due to GCC 16)
Date: Sat, 03 Oct 2026 14:29:58 +0000
Message-ID: <569854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569854
X-GitHub-Login: axelkar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build nixpkgs\#trunk`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347450429

### Relevant log output

```console
HOST_CC = Some(/nix/store/j1938gsbvbhkyz4kbmvjk56r479mkw3s-gcc-wrapper-16.2.0/bin/cc)
...
  cargo:warning=In file included from libdeflate/lib/adler32.c:28:
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:12: error: attribute 'target' argument 'no-evex512' is unknown
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      |            ^~~~~~~~~~~~~~~~
  cargo:warning=libdeflate/lib/lib_common.h:102:33: note: in definition of macro 'CONCAT_IMPL'
  cargo:warning=  102 | #define CONCAT_IMPL(a, b)       a##b
  cargo:warning=      |                                 ^
  cargo:warning=libdeflate/lib/lib_common.h:104:33: note: in expansion of macro 'CONCAT'
  cargo:warning=  104 | #define ADD_SUFFIX(name)        CONCAT(name, SUFFIX)
  cargo:warning=      |                                 ^~~~~~
  cargo:warning=libdeflate/lib/x86/adler32_template.h:135:1: note: in expansion of macro 'ADD_SUFFIX'
  cargo:warning=  135 | ADD_SUFFIX(reduce_to_32bits)(vec_t v_s1, vec_t v_s2, u32 *s1_p, u32 *s2_p)
  cargo:warning=      | ^~~~~~~~~~
```

### Additional context

evex512 was removed: https://gcc.gnu.org/gcc-16/changes.html

This affects Stalwart's webadmin too, which is how I had to discover this: https://hydra.nixos.org/build/346743126

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.0, NixOS, 26.11 (Zokor), 26.11.20261001.c59305b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.36pre20260912_203f85b2`
 - channels(root): `"home-manager, nixos"`
 - channels(axel): `""`
 - nixpkgs: `/nix/store/wswvrdgsdx3zq9gy1mqnbqnvdh087bbn-source`

### Notify maintainers

@ctron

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
GitHub: https://github.com/NixOS/nixpkgs/issues/569854
