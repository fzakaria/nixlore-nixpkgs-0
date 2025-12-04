From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: koreader: can't select Japanese text on 2025.10
Date: Thu, 04 Dec 2025 04:34:13 +0000
Message-ID: <467723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467723
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I've tested on both X.org and Wayland and the issue persists on both. Notably, this issue is NOT present on the official AppImage, if I run `appimage-run koreader-appimage-x86_64-v2025.10.AppImage` it works perfectly. I opened an issue upstream https://github.com/koreader/koreader/issues/14686 before realizing it was a nixpkgs issue.

Japanese text doesn't select. Holding click on a word/character most of the time does nothing, but sometimes if you hold click and then click somewhere else, it opens a dictionary entry just for the first character, and nothing highlights. (e.g. holding on the first character of 世界 only gives the dictionary entry for 世, not 世界).

If I try to drag to select text, no errors appear on console. If I hold click on a word, there is the following error that does not occur in the AppImage version:

```
12/04/25-15:22:55 ERROR failed to call event handler onWordSelection frontend/ui/trapper.lua:416: attempt to yield across C-call boundary
```

It might be better to temporarily wrap the official AppImage until this is resolved.

### Steps to reproduce

1. Have any Japanese dictionary installed
1. Open any document with Japanese text in KOreader
2. Try to select text

### Expected behaviour

Text selects properly.

### Screenshots

This video demonstration shows the issue.

[![weird issues with text selection in KOreader](https://img.youtube.com/vi/HJHg2lLMsQI/0.jpg)](https://www.youtube.com/watch?v=HJHg2lLMsQI)

### System metadata

```
[elnu@pang13:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.11 (Xantusia), 25.11.20251102.b3d51a0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/1wnxdqr2n1pj80lirh9pzsymslx8zd9l-source`
```

### Notify maintainers

@contrun @liberodark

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
GitHub: https://github.com/NixOS/nixpkgs/issues/467723
