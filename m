From: "John-Toohey" <John-Toohey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: guile: Texinfo documentation not accessible
Date: Fri, 05 Sep 2025 09:50:46 +0000
Message-ID: <440377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440377
X-GitHub-Login: John-Toohey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The `guile` package does not currently have texinfo documentation accessible via the `info` command. Given the incredibly temperamental servers of the official documentation, it would be quite useful to have the documentation offline. When running `info guile` it falls back to the man page.

### Steps to reproduce

Install `guile`.

`info guile`

### Expected behaviour

You should get access to the guile info pages

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I was able to fix this on my system by changing a line in the guile package from

```nix
outputs = [
	"out"
	"dev"
	"info"
];
```

to

```nix
outputs = [
	"out"
	"dev"
];
```

I cannot say _why_ this works, but it does.


### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250828.dfb2f12`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/4hm8lf740i8qvyg5pzdqfm0rpshwb7vn-source`



### Notify maintainers

(Not entirely sure if this is correct: there is no maintainer listed in the `guile` package but in all of the previous `guile` packages @civodul is a maintainer. If you are not a maintainer for this package, then sorry for atting you!)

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
GitHub: https://github.com/NixOS/nixpkgs/issues/440377
