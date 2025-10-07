From: "IntangibleW" <IntangibleW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rime-ice: input schema not displayed
Date: Tue, 07 Oct 2025 12:13:22 +0000
Message-ID: <449487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449487
X-GitHub-Login: IntangibleW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

I want to use `rime-ice` as my rime input schema and followed longDescription of the package but it didn't work.

### Steps to reproduce

1. Add following to 'configuration.nix'.
```nix
i18n.inputMethod = {
  enable = true;
    type = "fcitx5";
    fcitx5 = {
      addons = with pkgs; [
        fcitx5-rime
        rime-ice
      ];
      waylandFrontend = true;
  };
};
```
2. Add following to '$HOME/.local/share/fcitx5/rime/default.custom.yaml'.
```
patch:
  __include: rime_ice_suggestion:/
```
3. Redeploy rime.

### Expected behaviour

"雾凇拼音" should be displayed in rime's input schemas but it didn't.

### Screenshots

https://github.com/user-attachments/assets/4d74da8d-fa8d-4dfe-b7b2-59b7c2031d1a

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.49, NixOS, 25.11 (Xantusia), 25.11.20251002.7df7ff7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/9v6qa656sq3xc58vkxslqy646p0ajj61-source`
```
### Notify maintainers

@Moraxyc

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
GitHub: https://github.com/NixOS/nixpkgs/issues/449487
