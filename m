From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/fwupd: cannot disable firmware reports
Date: Sat, 18 Oct 2025 00:17:47 +0000
Message-ID: <453080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453080
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

fwupd has a feature where users can report firmware updates to "[help] hardware vendors to quickly identify failing and successful updates on real devices". This is opt-in, but fwupd will nag the user about it when running `fwupdmgr get-updates`, unless the feature is disabled. However, disabling this feature entails editing files in `/etc/fwupd/remotes.d/`, which are overwritten by NixOS when the system is activated, therefore re-enabling the feature. It also appears to be impossible to modify this from a NixOS configuration, as this configuration is remote-specific (`ReportURI`), but the NixOS module appears to only permit modification of the general config.

I feel like this is a recent issue, as I believe I have updated my firmware with fwupdmgr before on this install, but I don't recall running into this problem.

### Steps to reproduce

1. Update firmware with fwupd;
2. Run `fwupdmgr get-updates`;
3. Reject request to upload, and disable the feature;
4. Run `fwupdmgr get-updates` again, and notice that disabling did work;
5. Reboot the system;
6. Run `fwupdmgr get-updates` once more, and notice that it got re-enabled.

### Expected behaviour

It should remain disabled in step 6.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.1, NixOS, 25.11 (Xantusia), 25.11.20251015.544961d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.0`
 - nixpkgs: `/nix/store/rcsmdj802sk3w9l8m0b0bvdy0jiw2wgr-source`



### Notify maintainers

@R-VdP @JohnAZoidberg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453080
