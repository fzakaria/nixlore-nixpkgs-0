From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fontconfig 2.18: breaks Chromium font selection
Date: Mon, 13 Jul 2026 18:02:17 +0000
Message-ID: <541553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541553
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

Chromium on Gnome+Wayland doesn't use my selected fonts any more.

### Steps to reproduce

use chromium on latest gnome+wayland and change the fonts to use e.g. Trebuchet

### Expected behaviour

See Trebuchet.

To fix, I (Codex actually) had to add:
```nix
# fontconfig 2.18 lets generic fallbacks outrank these exact family names.
localConf = ''
  <?xml version="1.0"?>
  <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
  <fontconfig>
    ${lib.concatMapStrings (family: ''
      <match target="pattern">
        <test qual="first" name="family" compare="eq"><string>${family}</string></test>
        <edit name="family" mode="assign"><string>${family}</string></edit>
        <edit name="genericfamily" mode="delete"/>
      </match>
    '') [
      "Arial"
      "Arial Black"
      "Courier New"
      "Georgia"
      "Impact"
      "Tahoma"
      "Times New Roman"
      "Trebuchet MS"
      "Verdana"
      "Webdings"
    ]}
  </fontconfig>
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
 - host os: `Linux 6.18.38, NixOS, 26.11 (Zokor), 26.11.20260711.e7a3ca8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/xqn9dl7vvji4mmp8h57xc39p2dp752vx-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541553
