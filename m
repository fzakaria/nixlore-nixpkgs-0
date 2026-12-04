From: "nicobonada" <nicobonada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gamemode: gamemoded restarts before /run/wrappers is swapped, keeping old helper paths
Date: Fri, 04 Dec 2026 20:35:44 +0000
Message-ID: <597643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597643
X-GitHub-Login: nicobonada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version
- Unstable (27.05)

### Describe the bug

After switching to a generation where the `gamemode` derivation changes, the
`gamemoded` user service is restarted (the `restartTriggers` added in #553738),
but `switch-to-configuration` restarts user units before
`suid-sgid-wrappers.service` swaps `/run/wrappers`. The new process therefore
execs the previous generation's wrapper and keeps the old
`libexec/cpugovctl` / `libexec/procsysctl` paths.

polkit has already loaded the new `com.feralinteractive.GameMode.policy`, whose
`org.freedesktop.policykit.exec.path` annotations point at the new store path.
`pkexec`'s path lookup no longer matches, so it falls back to the generic
`org.freedesktop.policykit.exec` action. That action is not covered by
gamemode's `gamemode.rules`, so the user gets an authentication prompt even
though they are in the `gamemode` group.

The prompt goes away after a reboot, or after:

```console
systemctl --user daemon-reload
systemctl --user restart gamemoded.service
```

### Steps to reproduce

1. Enable `programs.gamemode.enable = true;` and add the user to the
   `gamemode` group.
2. Switch to a generation where `gamemode`'s store path changes, e.g. a
   nixpkgs update that rebuilds it.
3. Without logging out, launch any game through `gamemoderun` (or run
   `gamemoded -t`).
4. polkit asks for authentication to run
   `.../libexec/cpugovctl set performance` (and `procsysctl`) instead of
   applying the `gamemode` group rule.

### Expected behaviour

No prompt. The restarted `gamemoded` should use the current generation's helper
paths, and the `gamemode` group rule should authorize them.

### Relevant log output

```console
# System switch: user unit restarts before the wrappers are swapped
Dec 03 08:40:21 switch-to-configuration: starting the following user units: gamemoded.service, ...
Dec 03 08:40:21 systemd[1598]: Started gamemoded.
Dec 03 08:40:23 systemd[1]: Starting Create SUID/SGID Wrappers...
Dec 03 08:40:23 systemd[1]: Finished Create SUID/SGID Wrappers.

# Later, the stale helper path falls back to the generic pkexec action
Dec 04 16:09:19 polkitd[350134]: Operator of unix-session:4 FAILED to authenticate to gain authorization for action org.freedesktop.policykit.exec for unix-process:295988:7522305 [/nix/store/ml0h4yaiprx6fi5k02hld6bcz4lzx64p-gamemode-1.8.2/bin/gamemoded] (owned by unix-user:nico)
```

The current generation's policy points at
`/nix/store/13dcxbgdj6b5n4biix755y39hvdbx0pp-gamemode-1.8.2/libexec/...`,
while the running service kept
`/nix/store/ml0h4yaiprx6fi5k02hld6bcz4lzx64p-gamemode-1.8.2/libexec/...`.

### Additional context

- #553738 added

  ```nix
  restartTriggers = [
    cfg.package
    config.environment.etc."gamemode.ini".source
  ];
  ```

  It fixes the "service is not restarted at all" case, but not the ordering
  against `suid-sgid-wrappers.service`.
- The PR author noted: "I forgot changes to security wrappers wouldn't
  automatically included in the restart triggers."
- The unit still starts `${config.security.wrapperDir}/gamemoded`, so an early
  restart resolves the previous wrapper.
- Possible fixes: restart user units that consume security wrappers after
  `suid-sgid-wrappers.service`, or make the wrapper update participate in the
  restart triggers/ordering.
- This is not the "user missing from the gamemode group" case, and not #433514
  (ioprio). Once the service runs from the current generation, the specific
  actions are authorized without a prompt.

### System metadata

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.6, NixOS, 27.05 (Axolotl), 27.05.20261201.c555305`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.24.4) 2.35.6`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/59pnz1gpkii5dk7yqicznp9b4rxcnp63-source`
```

### Notify maintainers

@kira-bruneau

### Sanity checks

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.
- [x] I assert that I have read the automation/AI policy and that this issue report complies with it.

> AI assistance: investigation and initial draft by OpenCode (DeepSeek V4.1 Flash 1017); reviewed, verified, and edited by me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/597643
