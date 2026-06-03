From: "Thomasdezeeuw" <Thomasdezeeuw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration: 100% cpu usage
Date: Wed, 03 Jun 2026 08:00:43 +0000
Message-ID: <527469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527469
X-GitHub-Login: Thomasdezeeuw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When `switch-to-configuration` is ran via the systemd timer/service: `nixos-upgrade.service` it starts to use 100% of one cpu core. It seems to be hitting an error and trying again without any limit. Journalctl didn't have any output from the service.

Since it seems I'm not upgrading automatically any more I also tried running `nixos-rebuild switch --upgrade` manually, which gave the following error:
```
Unable to list users with logind: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/8dr14l2qs2ycblr1qrn1xlsw4q16f8a1-nixos-system-$HOST-26.05.1183.6b316287bae2/bin/switch-to-configuration switch' returned non-zero exit status 11.
```
### Steps to reproduce

Run `nixos-rebuild switch --upgrade` manually to replicate the last error. The service can be started with `systemctl start nixos-upgrade.service`

### Expected behaviour

No errors when updating. And if there was a problem no 100% cpu usage.

### Screenshots

The following are two flamegraphs that I captured for the process that ran `/nix/store/iqx66l22bwiky23pm7a6l6k5yqyrfd30-nixos-system-$HOST-25.11.11680.26c310a50f1d/bin/switch-to-configuration switch`.

https://github.com/user-attachments/assets/eb05f570-0dd0-4fca-8084-bb5d133c0879

https://github.com/user-attachments/assets/b11b7920-9422-417a-9f93-361e49c7278f

### Relevant log output
```console
Unable to list users with logind: Did not receive a reply. Possible causes include: the remote application did not send a reply, the message bus security policy blocked the reply, the reply timeout expired, or the network connection was broken.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/8dr14l2qs2ycblr1qrn1xlsw4q16f8a1-nixos-system-$HOST-26.05.1183.6b316287bae2/bin/switch-to-configuration switch' returned non-zero exit status 11.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.1183.6b316287bae2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05-small"`
 - nixpkgs: `/nix/store/gpv32dxsr0ldy3wvr3jsxiwdd4dm5hy0-nixos-26.05-small/nixos`

### Notify maintainers

I'm not sure if I'm using the old `switch-to-configuration` or the `-ng` version, so I'm not sure who to ping here.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527469
