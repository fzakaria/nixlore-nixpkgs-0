From: "melnary" <melnary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: "max" rejected for linkConfig options where it should be valid
Date: Wed, 22 Apr 2026 18:02:23 +0000
Message-ID: <512475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512475
X-GitHub-Login: melnary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

When defining options in [ `systemd.network.links.<name>.linkConfig`](https://search.nixos.org/options?channel=25.11&show=systemd.network.links.%3Cname%3E.linkConfig), there are a few keys which according to the documentation of systemd-networkd are allowed to take either a positive integer, or the value `"max"`, to set that option to the maximum value the link allows.

Though numeric values are currently always allowed by the module, the value `"max"` is rejected for multiple different options, where the type asserts are not correctly ordered.

The affected options I found so far:
  - `RxBufferSize`
  - `TxBufferSize`
  - `RxChannels`
  - `TxChannels`
  - `OtherChannels`
  - `CombinedChannels`

The documentation for these options can all be found in the manpage [systemd.link(5)](https://man7.org/linux/man-pages/man5/systemd.link.5.html), where each of these options supports a `"max"` value to be passed.

As of now the best way to set any of these options to the maximum value requires the use of `extraConfig`:
```nix
systemd.network.links."10-some-example-link" = {
  # ...
  extraConfig = ''
    [Link]
    RxBufferSize=max
  '';
};
```
..., or via setting the relevant options to a very high value (which could be the actual maximum value, or something which will be rounded down to it):
```nix
systemd.network.links."10-some-example-link" = {
  # ...
  linkConfig.RxBufferSize = 8192;
  # ...
};
```
Both work just fine and are accepted by systemd-networkd, as such this issue isn't causing any real trouble for anyone who can find these simple workarounds, however the obvious way should also be accepted.

This issue exists on the stable channel `25.11`, `unstable`, and the latest `master` branch.

### Steps to reproduce

Try using one of the options with `"max"` as the defined value:
```nix
systemd.network.links."10-some-example-link" = {
  # ...
  linkConfig.RxBufferSize = "max";
  # ...
};
```
This will return this error once evaluated:
```
trace: Systemd Link field `RxBufferSize' is not an integer
error: A definition for option `systemd.network.links."10-eth0".linkConfig' is not of type `attribute set of systemd option'.
```
### Expected behaviour

All of the listed options should allow both a positive integer (already true) and the value `"max"` to be passed.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

When searching on GitHub I've found numerous repositories which document this behavior, and work around it in the way listed above. This issue does affect some users of NixOS, however I've not been able to find any issue in the tracker for it so far, though it's possible I just used the wrong search terms. If you know of an issue which is already open and describing this issue, feel free to close this one as a duplicate!

Here's a good example of a NixOS user dealing with this issue in the wild: https://github.com/mdlayher/homelab/blob/598f1a50114d74559064f3a1db61c33cf05b4fc0/nixos/routnerr-3/networking.nix#L18

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 25.11 (Xantusia), 25.11.20260324.1073dad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/k0s4jd6lma1i20spn6zx0l9wsym45sdg-65lvd2sgh752p580mk6016wdkk3w828j-source`
```
### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/512475
