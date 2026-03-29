From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/i18n: `extraLocaleSettings.LOCALE` doesn't install packages when valid
Date: Sun, 29 Mar 2026 16:30:40 +0000
Message-ID: <504742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504742
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

In [the i18n nixos options module](./nixos/modules/config/i18n.nix), `extraLocaleSettings.LOCALE` doesn't install locales packages even when they are valid.

https://github.com/NixOS/nixpkgs/blob/1073dad219cb244572b74da2b20c7fe39cb3fa9e/nixos/modules/config/i18n.nix#L10-L15

It is documented that it doesn't take into account in the computation of which locales packages should be installed since it is more permissive than other options :

https://github.com/NixOS/nixpkgs/blob/1073dad219cb244572b74da2b20c7fe39cb3fa9e/nixos/modules/config/i18n.nix#L97-L101

But it might be possible to still make `extraLocaleSettings.LOCALE` try to resolve the associated locales packages to install when possible.

### Steps to reproduce

1. Set `i18n.extraLocaleSettings.LANGUAGE = "fr_FR"`
2. Observe that it doesn't install any valid `fr_FR` (i.e. `fr_FR.UTF-8/UTF-8`) local package.

### Expected behaviour

In [the i18n nixos options module](./nixos/modules/config/i18n.nix), make `extraLocaleSettings.LOCALE` try to resolve the associated locales packages to install when possible.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

- system: `"x86_64-linux"`
- host os: `Linux 6.19.8-cachyos-lto, NixOS, 26.05 (Yarara), 26.05.20260318.b40629e`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Determinate Nix 3.17.1) 2.33.3`
- channels(root): `""`
- nixpkgs: `/nix/store/7zfii5hhdj5lhrv02bbsqj70vcgq3c0r-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504742
