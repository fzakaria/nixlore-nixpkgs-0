From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/forgejo: can't setup admin account
Date: Sun, 19 Oct 2025 08:23:31 +0000
Message-ID: <453463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453463
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

I want to setup an admin account to restrict and control other accounts on a self-hosted Forgejo instance, but can't find a way to do this.

Using the `services.forgejo.useWizard = False` default option seems to create a default admin account whose secret/password i can't find; i also can't find any way to pre-set the admin account password, e.g. in `app.ini` settings.

Using `services.forgejo.useWizard = True` as a fallback (to setup everything through the first page visit) doesn't even start. The systemd error logs just shows:
```
systemd[1]: Starting Forgejo (Beyond coding. We forge.)...
(re-start)[542641]: forgejo.service: Failed to set up credentials: Protocol error
(re-start)[542641]: forgejo.service: Failed at step CREDENTIALS spawning /nix/store/kzrb4dk3n3m474b1iysgkndnd4zhm73n-unit-script-forgejo-pre-start/bin/forgejo-pre-start>
Oct 19 09:30:11 think systemd[1]: forgejo.service: Control process exited, code=exited, status=243/CREDENTIALS
```
What am i missing? I could improve the NixOS module documentation.

ps: I looked at https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/misc/forgejo.nix and the [Forgejo docs]( https://forgejo.org/docs/v8.0/admin/config-cheat-sheet/)

### Steps to reproduce

My settings:

services.forgejo = {
    enable = true;
    # useWizard = true;
    lfs.enable = true;
    dump.type = "tar.zst";

    settings.server.HTTP_PORT = 11444;
    settings.server.HTTP_ADDR = "127.0.0.1";
    settings.server.DOMAIN = "<someUrl>";
    settings.server.ROOT_URL = "https://<someUrl>";
  };

### Expected behaviour

useWizard = true; should show an admin page on first visit.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.3, NixOS, 25.05 (Warbler), 25.05.20251014.a493e93`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/lvx7qn6l7bbmq354d188ik8s06lmzg4s-source`

### Notify maintainers

@bendlas
@emilylange
@pyrox0

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/453463
