From: "jiannmeng" <jiannmeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: beeper: wrong timezone
Date: Tue, 31 Mar 2026 15:07:06 +0000
Message-ID: <505374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/505374
X-GitHub-Login: jiannmeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Timestamp on messages are in UTC rather than my timezone (GMT+8 / Timezone = "Asia/Kuala Lumpur")

### Steps to reproduce

1. Install beeper via home-manager ( `home.packages = [pkgs.beeper]` )
2. Run beeper
3. Beeper accounts: WhatsApp & Telegram, both local accounts instead of cloud
4. Check timestamp

### Expected behaviour

Timestamp should show 10.59pm (my timezone GMT+8) instead of 2.59pm (UTC)

### Screenshots

https://github.com/user-attachments/assets/dd45c809-3f0c-40a3-a474-cde8632b8454
(Message timestamp vs actual time)

### Relevant log output
```console

```
### Additional context

Similar to issue #309683 (closed).

I also tried uninstalling beeper from nix config files, and ran the AppImage from Beeper's website instead. Unlike the issue above, this did not fix the timezone issue.

I have tested inside my configuration.nix both of these separately :

- `time.timeZone = "Asia/Kuala Lumpur";`
- `services.automatic-timezoned.enable = true;`

But neither helped fix this.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260324.46db2e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fvb3fhm8c193i6692v5223bxpa5w2nv7-source`

### Notify maintainers

@jshcmpbll @edmundmiller @zh4ngx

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
GitHub: https://github.com/NixOS/nixpkgs/issues/505374
