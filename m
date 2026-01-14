From: "kik4444" <kik4444@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_OwOCR_1.7.5-unstable-2024-06-26_=E2=86=92_1.22.?= =?utf-8?q?7?=
Date: Wed, 14 Jan 2026 15:12:07 +0000
Message-ID: <480058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480058
X-GitHub-Login: kik4444
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

owocr

### Upstream version

1.22.7

### Nixpkgs version

1.7.5-unstable-2024-06-26

### Changelog

_No response_

### Additional context

I've tried to make my own Nix package for the latest version of owocr, but very quickly got out of my depth with my limited knowledge of nixpkgs. The major challenge for me is that, some time after the current nixpkgs version, upstream has added extra dependencies like `pytorch`, `opencv` and `pynputfix` (currently not packaged for Nix), as well as a submodule in its repository.

I wrote some ad-hoc git patches to try to rename pynputfix to just pynput (because I didn't want to package that too) and remove torch so I can test cpu-only mode. I managed to get the program to _start_ eventually, but it still crashes a few seconds after starting. The last exception I reached before giving up was `NameError: name 'TextDetector' is not defined` which occurs [on this line here](https://github.com/AuroraWright/owocr/blob/2398cbbd6f612fb57a6678731c930e16aadff3bc/owocr/ocr.py#L489). That object(?) is supposed to be included [from this line here](https://github.com/AuroraWright/owocr/blob/2398cbbd6f612fb57a6678731c930e16aadff3bc/owocr/ocr.py#L24) while the dependency itself comes from the submodule in the repo.

I can share my attempt to get this running, but I doubt it will be useful.

### Notify maintainers

@Sigmanificient 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/480058
