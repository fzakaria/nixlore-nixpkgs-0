From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: COSMIC desktop launches VSCode without new privileges
Date: Mon, 13 Apr 2026 09:51:06 +0000
Message-ID: <509500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/509500
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

I'm using the COSMIC DE (related to https://github.com/NixOS/nixpkgs/issues/259641) and when I start Vscode from the launcher then the integrated terminal is not allowed to call sudo.

When I start Vscode from the terminal with the `code` binary, then it works fine.

### Steps to reproduce
```nix
environment.systemPackages = with pkgs; [
      vscode
    ];
    services.displayManager.cosmic-greeter.enable = true;
    services.desktopManager.cosmic.enable = true;
```
Press Super to open the Launcher:

https://github.com/user-attachments/assets/5126fdae-f187-42d8-9b27-7a4c54aaa76d

Start VScode.

Run `sudo echo test` in the integrated terminal in VSCode

See that it rejects with "no new privileges flag is set".

-----

Addtionally: what is weird is that after I once started the application with `code` from the terminal, then the launcher seems to work fine.

I had no such problems under GNOME.

### Expected behaviour

Don't start without the new privileges flag set.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260405.68d8aa3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3+1`
 - nixpkgs: `/nix/store/gay80fqbpm2wakbsyd4in44gx0cwx3h5-source`
```
### Notify maintainers

VScode Maintainers:
@eadwu @bobby285271 @johnrtitor @JeffLabonte @wetrustinprize @oenu

COSMIC Maintainers:
@alyssais @nyabinary @HeitorAugustoLN @Pandapip1 @a-kenji @ahoneybun @drakon64 @michaelBelsanti @thefossguy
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
GitHub: https://github.com/NixOS/nixpkgs/issues/509500
