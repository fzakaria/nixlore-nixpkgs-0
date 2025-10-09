From: "RyanGibb" <RyanGibb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mautrix-whatsapp: legacy config fails to migrate
Date: Thu, 09 Oct 2025 08:15:32 +0000
Message-ID: <450210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450210
X-GitHub-Login: RyanGibb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

https://github.com/mautrix/whatsapp/releases/tag/v0.11.0 introduced a new yaml config format and a migrator from the old json format.

https://github.com/mautrix/whatsapp/releases/tag/v0.12.5 has removed the migrator (see also https://github.com/mautrix/whatsapp/issues/838) so the config generated in the service prestart is invalid https://github.com/NixOS/nixpkgs/blob/20c4598c84a671783f741e02bf05cbfaf4907cff/nixos/modules/services/matrix/mautrix-whatsapp.nix#L160-L192

### Steps to reproduce

Start the service

### Expected behaviour

The service to work

### Screenshots

_No response_

### Relevant log output

```console
Oct 09 08:01:58 owl systemd[1]: Started Mautrix-WhatsApp Service - A WhatsApp bridge for Matrix.
Oct 09 08:01:58 owl mautrix-whatsapp[12863]: Legacy bridge config detected, but hacky network config migrator is not set
Oct 09 08:01:58 owl systemd[1]: mautrix-whatsapp.service: Main process exited, code=exited, status=1/FAILURE
Oct 09 08:01:58 owl systemd[1]: mautrix-whatsapp.service: Failed with result 'exit-code'
```

### Additional context

Related is https://github.com/NixOS/nixpkgs/issues/407670

https://github.com/NixOS/nixpkgs/pull/420722 provides a fix but it is only in unstable

To fix this in stable 25.05 either this change needs to be pulled in the module or mautrix-whatsapp downgraded to 0.12.4

### System metadata

nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.50, NixOS, 25.05 (Warbler), 25.05.20251006.20c4598`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/store/b05iyrfmxk8ncq0wil6g44fz30clh4k9-d7s7pkgp0shkac0qwf2f9w956fi6rh1i-source`

### Notify maintainers

@frederictobiasc as the module maintainer

@SchweGELBin as https://github.com/NixOS/nixpkgs/commit/a331d44863d1f05e73157c2b8ac44b0e335bddbb was the breaking commit

@vskilet @ma27 @chvp as package maintainers as the module failure is due to a package upgrade

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/450210
