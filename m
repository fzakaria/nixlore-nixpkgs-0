From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnumake: "No impure bin sh" patch breaks usage with scripts without a shebang
Date: Wed, 31 Dec 2025 16:56:57 +0000
Message-ID: <475670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475670
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When `make` fails execute a file it retries to execute it using the default shell. In case of POSIX system this is done by calling `posix_spawn` with the `default_shell` variable, see [here](https://cgit.git.savannah.gnu.org/cgit/make.git/tree/src/job.c?h=4.4.1&id=d66a65ad5a0e31b287f53930b0f09e31801f1613#n2456). The "No impure bin sh" changes the `default_shell` variable from `"/bin/bash"` to `"sh"` but the `posix_spawn` function does not perform path lookup which results in a failure where such a script would normally succeed.

### Steps to reproduce

1. Create a script without a shebang `touch foo.sh && chmod +x foo.sh`
2. Create a Makefile that calls this script `printf "all:\n\t./foo.sh" > Makefile`
3. Run `make`

### Expected behaviour

The last command succeeds

### Screenshots

_No response_

### Relevant log output

```console
./foo.sh
make: ./foo.sh: No such file or directory
make: *** [Makefile:2: all] Error 127
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.1, NixOS, 26.05 (Yarara), 26.05.20251228.c0b0e0f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+1`
 - nixpkgs: `/nix/store/xzl5dhddgjxp2p18h5qpkhvlkp8128j1-source`

### Notify maintainers

@mdaniels5757 

cc @Mic92 as the patch author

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
GitHub: https://github.com/NixOS/nixpkgs/issues/475670
