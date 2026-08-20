From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/polkit: auth_keep does not work for users with strict UMask
Date: Thu, 20 Aug 2026 01:34:23 +0000
Message-ID: <554558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554558
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

polkit 127 improves AUTH_ADMIN_KEEP caching (https://github.com/polkit-org/polkit/pull/533), where re-authentication is not performed if the same cgroup+tty was previously authenticated. This check ends up querying cgroup paths, which are created by the user session and therefore respect that session's `UMask=` setting.

`polkitd` runs as an unprivileged user, so it can't read everything.
Because `polkitd` is unable to read the cgroup information, it cannot conclude that two command invocations from the same cgroup, and re-prompts the user.

### Steps to reproduce

1. Set `UMask=0007` on `user@.service` (`systemd.services."user@".serviceConfig.UMask = "0007";`)
2. Launch a graphical session, and open a terminal
3. Run `run0 true` twice
4. Notice how both times prompt the user via polkit

### Expected behaviour
```
$ run0 true
<prompts for auth>
$ run0 true
<returns immediately, no prompt>
```
### Screenshots

_No response_

### Relevant log output
```console
Note: I had to patch polkit for the AUTHZ_DEBUG statements; those aren't from upstream polkit

Aug 19 19:52:33 kestrel polkitd[202610]: system-bus-name::1.3 is inquiring whether system-bus-name::1.1490 is authorized for org.freedesktop.systemd1.manage-units
Aug 19 19:52:33 kestrel polkitd[202610]:  user of caller is unix-user:root
Aug 19 19:52:33 kestrel polkitd[202610]:  user of subject is unix-user:skye
Aug 19 19:52:33 kestrel polkitd[202610]: checking whether system-bus-name::1.1490 is authorized for org.freedesktop.systemd1.manage-units
Aug 19 19:52:33 kestrel polkitd[202610]:   0x596874032470
Aug 19 19:52:33 kestrel polkitd[202610]: Checking whether session 21 is active.
Aug 19 19:52:33 kestrel polkitd[202610]: Session 21 has UID 60188.
Aug 19 19:52:33 kestrel polkitd[202610]: UID 60188 has state active.
Aug 19 19:52:33 kestrel polkitd[202610]:  subject is in session 21 (local=1 active=1)
Aug 19 19:52:34 kestrel polkitd[202610]: AUTHZ_DEBUG: pidfd_is_safe a=1 b=1
Aug 19 19:52:34 kestrel polkitd[202610]: AUTHZ_DEBUG: pid_a=203192 pid_b=0 pid_parent=169373 cgroup_a=0 cgroup_b=0 cgroup_parent=0
Aug 19 19:52:34 kestrel polkitd[202610]: AUTHZ_DEBUG: FAIL at polkitbackendinteractiveauthority.c:3319
Aug 19 19:52:34 kestrel polkitd[202610]: checking whether system-bus-name::1.1490 is authorized for org.gnome.controlcenter.remote-session-helper
Aug 19 19:52:34 kestrel polkitd[202610]:   0x5968740a6530
Aug 19 19:52:34 kestrel polkitd[202610]: Checking whether session 21 is active.
Aug 19 19:52:34 kestrel polkitd[202610]: Session 21 has UID 60188.
Aug 19 19:52:34 kestrel polkitd[202610]: UID 60188 has state active.
Aug 19 19:52:34 kestrel polkitd[202610]:  subject is in session 21 (local=1 active=1)
Aug 19 19:52:34 kestrel polkitd[202610]:  challenge (implicit_authorization = auth_admin_keep)
```
### Additional context

This is the underlying issue behind #488811, as systemd-homed has a default `UMask=007` setting.

This issue can be worked around by giving `CAP_DAC_READ_SEARCH` to polkit.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.8, NixOS, 26.11 (Zokor), 26.11.20260817.ec2d622`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ab93n7qqycnn3xfdnav0wnqqigvddd5r-source`

### Notify maintainers

@zimward

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/554558
