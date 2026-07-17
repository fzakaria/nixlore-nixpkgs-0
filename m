From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: noto-fonts: Missing static formats
Date: Fri, 17 Jul 2026 03:03:35 +0000
Message-ID: <542796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542796
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Looking at the packaging scripts, we only copy in unhinted, variable geometry fonts.

These are not compatible with all software, and result in ugly font rendering.

### Steps to reproduce

Use this in either NixOS or home manager.
```
   fonts.fontconfig.defaultFonts = {
      sansSerif = [ "Noto Sans"  ];
      serif     = [ "Noto Serif" ];
    };
```
View rendering of non-Regular styles in applications that do not use a modern library for loading and rendering fonts (i.e. Qt5)

### Expected behaviour

Font's should look good in all software.

### Screenshots

I.e. Qt5 Cantata uses this ugly bold font, I assume "auto-bolded" from the Base font. I can't imagine how much worse this would look for Italics.

https://github.com/user-attachments/assets/7f6c8623-47ce-4a8f-b2e6-e1dcd1cfe92f

### Relevant log output
```console
$ for STYLE in Regular Bold Italic; do ls -l /nix/store/q6qdajid5w1n15vxh8fki8lns23dj7aq-noto-fonts-2026.07.01/share/fonts/noto/ | grep $STYLE | wc -l ; done
129
3
5
```
### Additional context

There's two packages, noto-fonts-cjk-serif-static, and noto-fonts-cjk-sans-static, that do ship with static variants, but IMHO having these as separate font packages is an easy footgun.

### System metadata

N/A issue is a long standing package issue.

### Notify maintainers

@mathnerd314
@emily
@jopejoe1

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
GitHub: https://github.com/NixOS/nixpkgs/issues/542796
