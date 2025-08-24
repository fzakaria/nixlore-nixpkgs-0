From: "danjl1100" <danjl1100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zellij: add no-web-server variant
Date: Sun, 24 Aug 2025 19:35:35 +0000
Message-ID: <436559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436559
X-GitHub-Login: danjl1100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Additional context

I'm curious how much general interest there is in maintaining the `zellij-no-web-server` variant.  I personally plan on using the web-enabled version in certain cases (VMs mostly) but prefer my default to have web functionality statically disabled.

The [docs](https://zellij.dev/documentation/web-client.html) mention to remove the crate feature `web_server_capability` in order to disable the web server capability statically.  Upstream distributes a separate binary for this option, and I would appreciate having the same option easily-accessible (pre-built) in nixpkgs.

This is a proof of concept of the build override.   Ideally this would be available as a package named `zellij-no-web-server` or similar (or `zellij.no-web-server`?)
```
{pkgs ? import <nixpkgs> {}}:
pkgs.zellij.overrideAttrs (oldAttrs: {
  postPatch =
    (oldAttrs.postPatch or "")
    + ''
      substituteInPlace Cargo.toml \
        --replace-fail ', "web_server_capability"' ""
    '';
})
```
or
```
{pkgs ? import <nixpkgs> {}}:
pkgs.zellij.override { enableWebServer = false; }
```
### Notify maintainers

@therealansh @0x4A6F @wahjava @pyrox0 @matthiasbeyer @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/436559
