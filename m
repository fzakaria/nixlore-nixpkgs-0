From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fakeroot
Date: Fri, 12 Jun 2026 19:10:19 +0000
Message-ID: <531118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/531118
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. `nix build .#fakeroot.src --rebuild`
2. Fix the hash mismatch
3. `nix build .#fakeroot`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
libtool: link: gcc -g -O2 -o simple simple.o  -ldl
make[2]: *** No rule to make target 'wrapawk', needed by 'wrapped.h'.  Stop.
make[2]: Leaving directory '/build/source'
make[1]: *** [Makefile:702: all-recursive] Error 1
make[1]: Leaving directory '/build/source'
make: *** [Makefile:474: all] Error 2
```

### Additional context

When comparing what's cached against the fixed hash, it seems Debian dropped `wrapawk`:
```
$ LANG=C diff -ur /nix/store/1z6d7m3jpks0fmf3spd4ncyn6i1d1sa7-source /nix/store/giy0z77nqlnd26zk9y529zlskb43zs18-source
Only in /nix/store/1z6d7m3jpks0fmf3spd4ncyn6i1d1sa7-source: wrapawk
```

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.11 (Zokor), 26.11.20260528.4bc1032`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.0) 2.34.6`
 - nixpkgs: `/nix/store/kxf3k5sdq5cbs13sm9w109p5m9lyzh7x-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/531118
