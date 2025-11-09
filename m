From: "wq9578" <wq9578@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: acsccid: fails to recognize smart card reader as library not found: wrong directory path /var/lib/pcsc/drivers
Date: Sun, 09 Nov 2025 18:23:43 +0000
Message-ID: <460107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460107
X-GitHub-Login: wq9578
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The package tries to access a non-existent directory `/var/lib/pcsc/drivers`.

The log trace contains: `Cannot open PC/SC drivers directory: /var/lib/pcsc/drivers `
There is no directory `/var/lib/pcsc/drivers`.

### Steps to reproduce

Details [here](https://github.com/acshk/acsccid/issues/40).

### Expected behaviour

Smart card reader detection message: `Using reader with a card: ACS APG8201-B2`

### Relevant log output

```console
00000030 [139910795724928] ../src/hotplug_libudev.c:122:HPReadBundleValues() Cannot open PC/SC drivers directory: /var/lib/pcsc/drivers
00000002 [139910795724928] ../src/hotplug_libudev.c:123:HPReadBundleValues() Disabling USB support for pcscd.
```

### System metadata

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.57, NixOS, 25.05 (Warbler), 25.05.812378.ca534a76c4af`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/8i75in6azd7njlw191gnc5zyg9ds0jh1-nixos-25.05.812378.ca534a76c4af/nixos`
```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/460107
