From: "gsmith-alvarez" <gsmith-alvarez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rStudio-server
Date: Sun, 04 Oct 2026 20:24:24 +0000
Message-ID: <570267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570267
X-GitHub-Login: gsmith-alvarez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```bash
$ nix build --impure --expr \
    'let f = builtins.getFlake "github:NixOS/nixpkgs/nixos-unstable";
     in f.legacyPackages.x86_64-linux.rstudio'
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/347918926#tabs-summary

### Relevant log output

```console
[100%] Linking CXX executable rsession
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::grammar::detail::error_cat_type::default_error_condition(int) const':
SessionRUtil.cpp:(.text._ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls7grammar6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat'
/nix/store/y5sgl0vvrpbcwgjwpjs60r1hg0gi7i0n-binutils-2.46/bin/ld.bfd: CMakeFiles/rsession.dir/modules/SessionRUtil.cpp.o: in function `boost::urls::detail::error_cat_type::default_error_condition(int) const':
SessionRUtil.cpp:(.text._ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi[_ZNK5boost4urls6detail14error_cat_type23default_error_conditionEi]+0xd): undefined reference to `boost::urls::grammar::detail::condition_cat'
collect2: error: ld returned 1 exit status
make[2]: *** [src/cpp/session/CMakeFiles/rsession.dir/build.make:5041: src/cpp/session/rsession] Error 1
make[1]: *** [CMakeFiles/Makefile2:1743: src/cpp/session/CMakeFiles/rsession.dir/all] Error 2
make: *** [Makefile:156: all] Error 2
```

### Additional context

Seems to be failing at the linking phase:
`undefined reference to boost::urls::grammar::detail::condition_cat` 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.2.8, NixOS, 26.11 (Zokor), 26.11.20260928.7a0f122`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/s7cw0cq2w6qdqixcif23fsacbka4cv0j-source`

### Notify maintainers

@TomaSajt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/570267
