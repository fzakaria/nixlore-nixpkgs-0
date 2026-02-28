From: "aSapien" <aSapien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pango: pango crashes on macOS when an emoji is entered into a text field
Date: Sat, 28 Feb 2026 12:34:08 +0000
Message-ID: <495186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495186
X-GitHub-Login: aSapien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Many packages use [pango](https://www.pango.org/) and it is generally stable.  However, I've recently hit a branch in pango that resulted in a crash in MacOS. 

While my specific use-case involved an Emacs flow and relies on existing database state to reproduce, I found that the bug has been reported and fixed upstream in [this issue](https://gitlab.gnome.org/GNOME/pango/-/issues/871).

Unfortunately though, there hasn't been a pango release with the fix yet. 
Other package managers (i.e Brew) fix the issue by [applying the patch](https://github.com/Homebrew/homebrew-core/blob/12d8d66e71895b6a87116287de4d333de230074b/Formula/p/pango.rb#L39-L43) in the formula.

Can we take a similar approach and apply the [patch](https://gitlab.gnome.org/GNOME/pango/-/commit/ec1c5d62ea0138c33a3ceaf458adf0bcf13cd912.diff) in Nixpkgs#pango please?

I'm willing to introduce a the PR.

### Steps to reproduce

As per [original report](https://gitlab.gnome.org/GNOME/pango/-/issues/871):
- start gtk4-widget-factory
- select the "Page 3" tab
- right-click into a text box and select "Insert Emoji"
- observe that the application crashes with this message:

```
(gtk4-widget-factory:96563): Pango-WARNING **: 14:14:04.864: couldn't load font "emoji Not-Rotated With-Color 17.279px", modified variant/weight/stretch as fallback, expect ugly output.
(gtk4-widget-factory:96563): Pango-ERROR **: 14:14:04.864: Could not load fallback font, bailing out.
Trace/BPT trap
```

### Expected behaviour

Should not crash

### Screenshots

_No response_

### Relevant log output

```console
(gtk4-widget-factory:96563): Pango-WARNING **: 14:14:04.864: couldn't load font "emoji Not-Rotated With-Color 17.279px", modified variant/weight/stretch as fallback, expect ugly output.
(gtk4-widget-factory:96563): Pango-ERROR **: 14:14:04.864: Could not load fallback font, bailing out.
Trace/BPT trap
```

### Additional context

It seems that the underlying issue may somehow correspond to a 2023 report here: https://github.com/NixOS/nixpkgs/issues/236671

However, the upstream bug report is addressing range of versions released in 2025, therefore I'm not sure whether it will anyhow contribute to it as well.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.33.1`
 - nixpkgs: `/nix/store/kkx2hzq20ggrwhy385jglnxjncg4lqck-source`

### Notify maintainers

@7c6f434c @bobby285271 @dasj19 @hedning @jtojnar

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495186
