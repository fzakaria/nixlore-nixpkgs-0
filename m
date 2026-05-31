From: "P1roks" <P1roks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwmblocks: fails to build when conf is set
Date: Sun, 31 May 2026 09:06:17 +0000
Message-ID: <526258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526258
X-GitHub-Login: P1roks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The migartion to gcc 15 broke dwmblocks, when conf is set, then it does not compile and fails with error
`cp: target 'gcc15': No such file or directory`

### Steps to reproduce

1. add dwmblocks with conf overridden to packages

### Expected behaviour

I was able to determine the cause of this bug.
It is the following line in dwmblocks derivation:
```nix
lib.optionalString (conf != null) "cp ${configFile} blocks.def.h"
    + ''
      # gcc15
      substituteInPlace dwmblocks.c \
        --replace-fail 'void termhandler()' 'void termhandler(int signum)'
    '';
```
Due to there not being a newline or any other whitespace after blocks.def.h, bash sees blocks.def.h# gcc15 and doesn't treat it as a comment.
The simplest fix would be to either add a newline after blocks.def.h or remove the # gcc15 comment
e.g.
```nix
lib.optionalString (conf != null) "cp ${configFile} blocks.def.h\n"
    + ''
      # gcc15
      substituteInPlace dwmblocks.c \
        --replace-fail 'void termhandler()' 'void termhandler(int signum)'
    '';
```

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260528.ec942ba`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/lff22h6g4kvy848a7z8prfb0cgmy2hgy-source`

### Notify maintainers

@sophrosyne97 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/526258
