From: "TheOddler" <TheOddler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvdplusrwtools: growisofs not working (missing mkisofs)
Date: Wed, 04 Mar 2026 10:13:52 +0000
Message-ID: <496529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/496529
X-GitHub-Login: TheOddler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

The `dvdplusrwtools` package provides the app `growisofs` but when running it will fail saying `mkisofs` is missing.

A simple fix is to also add the package `cdrtools` which provides the `mkisofs` tool, and then everything works.

### Steps to reproduce

* Add `dvdplusrwtools` to your `systemPackages`
* Make sure you do not have `cdrtools`, nor `cdrkit` in your `systemPackages`
* Run `growisofs`: something like `growisofs -M /dev/sr0 -J -R /home/name/folder/path`
* It will complain `mkisofs` is not available

### Expected behaviour

`dvdplusrwtools` should include all needed dependencies correctly

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

I see that `dvdplusrwtools` has `cdrtools` as build inputs, but that doesn't seem enough to actually run.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.68, NixOS, 25.11 (Xantusia), 25.11.20260203.e576e3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"home-manager-22.11.tar.gz, nixos-25.11, nixos-unstable"`
 - channels(pablo): `""`
 - nixpkgs: `/nix/store/kgp2lkqawayipws2p64flyp06sgzzf0r-source`


### Notify maintainers

@wegank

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
GitHub: https://github.com/NixOS/nixpkgs/issues/496529
