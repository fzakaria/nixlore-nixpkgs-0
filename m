From: "noughtmare" <noughtmare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kwallet: 6.18 breaks autologin
Date: Sat, 27 Sep 2025 09:53:55 +0000
Message-ID: <446596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446596
X-GitHub-Login: noughtmare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

See https://bugs.kde.org/show_bug.cgi?id=509680:

> since v6.18.0, kwallet ships a file named org.freedesktop.impl.portal.desktop.kwallet.service. The presence of this file breaks automatic wallet unlocking via kwallet-pam. Right after logging in, the user is asked to enter the wallet password, although kwallet-pam is properly set up.
>
> Both downgrading to v6.17.0 and removing said file makes the automatic unlocking work again.

### Steps to reproduce

1. Use kdewallet
2. Name your default wallet `kdewallet` and give it the same password as your login (use blowfish)
3. Reboot
4. Login
5. The wallet does not auto unlock, a wallet unlock dialog will appear

### Expected behaviour

The wallet should auto-unlock on login

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Neither removing the file or downgrading is easy to do as an end user, so I hope a fix can be provided by nixpkgs.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7, NixOS, 25.11 (Xantusia), 25.11pre863594.0147c2f1d54b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/store/4lxyz3xjdqa3gz02rs56gw8c3wyz1nqn-nixos/nixos`



### Notify maintainers

@ttuegel @nyanloutre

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
GitHub: https://github.com/NixOS/nixpkgs/issues/446596
