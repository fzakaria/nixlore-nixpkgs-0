From: "linus307" <linus307@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/security.wrappers: off-by-one skips CAP_LAST_CAP when raising ambient capabilities
Date: Sun, 05 Jul 2026 11:21:38 +0000
Message-ID: <538650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538650
X-GitHub-Login: linus307
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`security.wrappers` has an off-by-one error when raising file capabilities into the ambient capability set.

`get_last_cap()` reads `/proc/sys/kernel/cap_last_cap`:

https://github.com/NixOS/nixpkgs/blob/9ce19649db7ee7c69660a07c15e1a2be4d8fa431/nixos/modules/security/wrappers/wrapper.c#L49-L64

`cap_last_cap` is the highest valid capability number, inclusive.

However, the capability loop in `make_caps_ambient()` uses `cap < last_cap`:

https://github.com/NixOS/nixpkgs/blob/9ce19649db7ee7c69660a07c15e1a2be4d8fa431/nixos/modules/security/wrappers/wrapper.c#L119

As a result, the capability numbered `last_cap` is never considered for `PR_CAP_AMBIENT_RAISE`.

On current kernels, `/proc/sys/kernel/cap_last_cap` is `40`, corresponding to `CAP_CHECKPOINT_RESTORE`. This means `security.wrappers` cannot propagate `CAP_CHECKPOINT_RESTORE` to the wrapped program through the ambient capability set.

I also observed this with `WRAPPER_DEBUG`: configured lower-numbered capabilities are raised, `CAP_SETPCAP` is deliberately skipped, but capability 40 is never attempted.

The loop condition should use `<=` instead of `<` so that the highest valid capability is included.

### Steps to reproduce

1. List the supported capabilities:
```sh
capsh --decode=$(grep CapBnd /proc/1/status | cut -f2)
```
Output:
```text
0x000001ffffffffff=cap_chown,cap_dac_override,cap_dac_read_search,cap_fowner,cap_fsetid,cap_kill,cap_setgid,cap_setuid,cap_setpcap,cap_linux_immutable,cap_net_bind_service,cap_net_broadcast,cap_net_admin,cap_net_raw,cap_ipc_lock,cap_ipc_owner,cap_sys_module,cap_sys_rawio,cap_sys_chroot,cap_sys_ptrace,cap_sys_pacct,cap_sys_admin,cap_sys_boot,cap_sys_nice,cap_sys_resource,cap_sys_time,cap_sys_tty_config,cap_mknod,cap_lease,cap_audit_write,cap_audit_control,cap_setfcap,cap_mac_override,cap_mac_admin,cap_syslog,cap_wake_alarm,cap_block_suspend,cap_audit_read,cap_perfmon,cap_bpf,cap_checkpoint_restore
```
2. Count them:
```sh
capsh --decode=$(grep CapBnd /proc/1/status | cut -f2) | cut -d= -f2- | tr ',' '\n' | wc -l
```
Output:
```text
41
```
The capabilities are numbered `0` through `40` inclusive. The wrapper loop uses `cap < last_cap`, so capability `40` is skipped.

### Expected behaviour

All supported capabilities, including the highest valid capability (`cap_last_cap`), should be considered for `PR_CAP_AMBIENT_RAISE`.

With `cap_last_cap == 40`, capability `40` (`CAP_CHECKPOINT_RESTORE`) should be propagated to the wrapped program when configured.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/pfwrb65dsv8phlsf1m98bvz11cvgb290-source`

### Notify maintainers

@Mic92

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
GitHub: https://github.com/NixOS/nixpkgs/issues/538650
