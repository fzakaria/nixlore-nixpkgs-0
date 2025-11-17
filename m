From: "cakcakcakcak" <cakcakcakcak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cowsay: cowthink prints speech bubbles instead of thought bubbles because argv[0] is not "cowthink"
Date: Mon, 17 Nov 2025 18:02:57 +0000
Message-ID: <462638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462638
X-GitHub-Login: cakcakcakcak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

when installing cowsay from nixpkgs (pkgs/applications/misc/cowsay), invoking cowthink produces a speech balloon instead of a thought balloon (indicated by lines drawn from the cow's mouth rather than a series of bubbles).

my understanding is that cowthink is ordinarily a simple symlink to the cowsay script, which in turn decides whether to draw a thought balloon vs a speech balloon by inspecting argv[0] (the program name). in the current nixpkgs derivation, cowthink is not installed in a way that preserves argv[0] == "cowthink", so cowthink behaves like cowsay.

i am sure this bug is present in the stable branch as well, though i have not tested this for myself

### Steps to reproduce

1. Build the cowsay package from nixpkgs
2. Run: ./result/bin/cowthink "I think therefore I am"
3. Observe that the output produces a speech balloon (like cowsay) instead of a thought balloon.

### Expected behaviour

cowthink should produce a thought balloon, indicated by a series of bubbles leading from the cow to the text container

### Screenshots
```
[nix-shell:~]$ cowsay hello!
 ________
< hello! >
 --------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||

[nix-shell:~]$ cowthink hello!
 ________
< hello! >
 --------
        \   ^__^
         \  (oo)\_______
            (__)\       )\/\
                ||----w |
                ||     ||
```
### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251111.9da7f1c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cjjpqrp9xy44j5fjh3mygyxy3i7mslj2-source`
```
### Notify maintainers

@rob
@anthonyroussel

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462638
