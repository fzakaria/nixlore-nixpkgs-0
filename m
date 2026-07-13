From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hardinfo2: cannot start systemd service
Date: Mon, 13 Jul 2026 03:02:13 +0000
Message-ID: <541297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541297
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Starting `hardinfo2.service` shows this error:

```log
○ hardinfo2.service - Hardinfo2 support for root access
     Loaded: loaded ([/etc/systemd/system/hardinfo2.service](file:///etc/systemd/system/hardinfo2.service); linked; preset: ignored)
     Active: inactive (dead)

Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20873]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 34: [: =: unary operator expected
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20873]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 39: [: =: unary operator expected
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20873]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 42: /run/hardinfo2/systype: No such file or directory
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20891]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 45: chown: command not found
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20892]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 48: chmod: command not found
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20893]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 52: modprobe: command not found
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20894]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 53: modprobe: command not found
Jul 13 10:39:48 flyrard hwinfo2_fetch_sysdata[20895]: /nix/store/kjhy79ziaznzlihk1qcnc35lblkjdhfm-hardinfo2-2.2.16/bin/.hwinfo2_fetch_sysdata-wrapped: line 54: modprobe: command not found
Jul 13 10:39:48 flyrard systemd[1]: hardinfo2.service: Deactivated successfully.
Jul 13 10:39:48 flyrard systemd[1]: Finished Hardinfo2 support for root access.
```

### Steps to reproduce

Add `hardinfo2` to `systemd.packages` in NixOS configuration. Then run `systemctl start hardinfo2`.

### Expected behaviour

The service starts without errors.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.91, NixOS, 26.05 (Yarara), 26.05.20260531.b51242d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/ulysses/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/ulysses/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/ulysses/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/ulysses/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/ulysses/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/hmqgwax4s290mg1mi1g9vbabyjckr0db-lix-2.94.2/share`
 - nixpkgs: `/nix/store/i936ws2xplkqgbzkxkacqqq2dpag3ndf-source`

### Notify maintainers

@Sigmanificient @06kellyjac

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
GitHub: https://github.com/NixOS/nixpkgs/issues/541297
