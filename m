From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/regreet: Warns about rename when not using `greetd.regreet`
Date: Sun, 17 Aug 2025 02:16:10 +0000
Message-ID: <434362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434362
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

My config doesn't even include the string `greetd` but every time I reload it says

```plain
evaluation warning: `greetd.regreet` was renamed to `regreet`
```

According to the release notes it should only warn when using the old `greetd.regreet` which I'm not doing
https://github.com/NixOS/nixpkgs/blob/96a53d115f1eed5e292fd18aed2f486031734281/doc/release-notes/rl-2511.section.md?plain=1#L43
and a quick search through the module's code didn't turn up any answers, I wonder if the regreet module is itself referencing `greetd.regreet`?

### Steps to reproduce

```
{
  programs.regreet.enable = true;
}
```

### Expected behaviour

No warning

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.0, NixOS, 25.11 (Xantusia), 25.11.20250814.fbcf476`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/75d0qr8zvhv921ili0y2fqxa5drk9xpi-source`

### Notify maintainers

Doesn't have a `meta.maintainers` but most of it seems to have been written by 
@Enzime and @fufexan 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/434362
