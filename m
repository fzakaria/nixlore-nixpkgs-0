From: "plzfgme" <plzfgme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang: `clang++ --print-file-name=libstdc++.a` not work
Date: Fri, 14 Nov 2025 05:43:49 +0000
Message-ID: <461469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461469
X-GitHub-Login: plzfgme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

clang++ cannot print the path of libstdc++.a.

```
❯ clang++ --print-file-name=libstdc++.a
libstdc++.a
```

I have used NIX_DEBUG to print the flages, it contains `-B/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/gcc/x86_64-unknown-linux-gnu/14.3.0`, but libstdc++.a is in `/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/ `

After I added `-B/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/ `, it printed the path correctly.

```
❯ zsh tmp.sh # tmp.sh is just `/nix/store/z42x51lsd78mzyxpp7shaii8a1zlglk3-clang-18.1.8/bin/clang++` + NIX_DEBUG flags + `-B/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/ `
/nix/store/ffrg0560kj0066s4k9pznjand907nlnz-gcc-14.3.0/lib/libstdc++.a
```

### Steps to reproduce

1. nix shell nixpkgs#clang
2. clang++ --print-file-name=libstdc++.a


### Expected behaviour

prints actual path of libstdc++.a

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.4, NixOS, 25.11 (Xantusia), 25.11.20251022.01f116e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/sqilaxdxljyalv530z1qrd1q3nd4lyxq-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/461469
