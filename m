From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fwupd-refresh.service fails with `Failed to obtain auth`
Date: Fri, 12 Jun 2026 02:22:43 +0000
Message-ID: <530906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/530906
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05pre)

### Describe the bug

`fwupd-refresh.service` fails with `Failed to obtain auth` when the automatic `fwupd-refresh.timer` runs. The failed oneshot service is then reported by `switch-to-configuration`, causing `nixos-rebuild switch` to exit nonzero.

AFAICT this is a fwupd/Polkit integration issue. The generated service runs:

```ini
User=fwupd-refresh
ExecStart=/nix/store/...-fwupd-2.1.4/bin/fwupdmgr refresh
```

The refresh downloads LVFS metadata successfully, then fails at the authorization step:

```text
Downloading...: 100.0%
Authenticating...: 100.0%
Failed to obtain auth
```

From local inspection, `fwupdmgr refresh` requires authorization for the remote metadata actions such as:

```text
org.freedesktop.fwupd.get-remotes
org.freedesktop.fwupd.refresh-remote
```

The packaged policy allows active local sessions/admin auth, but the timer runs as the non-interactive `fwupd-refresh` service user, so there is no interactive authentication path.

This seems related to #288598 because the same timer/service can break activation, but the observed failure mode here is polkit authorization rather than fwupd client/server version skew.

### Steps to reproduce

1. Enable fwupd:

   ```nix
   services.fwupd.enable = true;
   ```

2. Use nixpkgs `35d351cdbd653bbe8f523b7fc6b901fc272ec75d` / NixOS `26.05pre-git` with fwupd `2.1.4`.

3. Let `fwupd-refresh.timer` fire, or start the refresh service.

4. Run `nixos-rebuild switch` after the service has failed.

### Expected behavior

The automatic refresh service should either:

- have the required non-interactive authorization to refresh fwupd metadata,
- not be enabled by default,
- not cause system activation/switching to fail, or
- be implemented in a way that does not require an interactive Polkit authorization path.

### Relevant log output

```console
warning: the following units failed: fwupd-refresh.service
× fwupd-refresh.service - Refresh fwupd metadata and update motd
     Loaded: loaded (/etc/systemd/system/fwupd-refresh.service; linked; preset: ignored)
    Drop-In: /nix/store/nwqgzy9mnfhi7kxvvwayvjmmlv3rg642-system-units/fwupd-refresh.service.d
             └─overrides.conf
     Active: failed (Result: exit-code) since Thu 2026-06-11 22:10:30 EDT; 762ms ago
 Invocation: ea02709e3b4146d383facdd082af95e2
TriggeredBy: ● fwupd-refresh.timer
       Docs: man:fwupdmgr(1)
    Process: 3017164 ExecStart=/nix/store/h8035y9q2wdq5if7if29nwr2a9virj4r-fwupd-2.1.4/bin/fwupdmgr refresh (code=exited, status=1/FAILURE)
   Main PID: 3017164 (code=exited, status=1/FAILURE)

Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Downloading…: 98.1%
Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Downloading…: 99.0%
Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Downloading…: 99.9%
Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Downloading…: 100.0%
Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Authenticating…: 100.0%
Jun 11 22:10:30 luminous-lemon fwupdmgr[3017164]: Failed to obtain auth
Jun 11 22:10:30 luminous-lemon systemd[1]: fwupd-refresh.service: Main process exited, code=exited, status=1/FAILURE
Jun 11 22:10:30 luminous-lemon systemd[1]: fwupd-refresh.service: Failed with result 'exit-code'.
Jun 11 22:10:30 luminous-lemon systemd[1]: Failed to start Refresh fwupd metadata and update motd.
Command 'systemd-run -E LOCALE_ARCHIVE -E NIXOS_INSTALL_BOOTLOADER -E NIXOS_NO_CHECK --collect --no-ask-password --pipe --quiet --service-type=exec --unit=nixos-rebuild-switch-to-configuration /nix/store/l241ba9mrkc68vfchrxg07c4r6pqj4dw-nixos-system-luminous-lemon-26.05pre-git/bin/switch-to-configuration switch' returned non-zero exit status 4.
```

### Workaround

Keep fwupd available for manual firmware updates, but mask the automatic refresh units:

```nix
services.fwupd.enable = true;
systemd.services.fwupd-refresh.enable = false;
systemd.timers.fwupd-refresh.enable = false;
```

Manual firmware maintenance still works through:

```console
fwupdmgr refresh
fwupdmgr update
```

### System metadata

```console
- system: x86_64-linux
- host os: Linux 6.18.34, NixOS, 26.05pre-git (Yarara), 26.05pre-git
- fwupd: 2.1.4
- nixpkgs revision: 35d351cdbd653bbe8f523b7fc6b901fc272ec75d
```

### Notify maintainers

@r-vdp @JohnAZoidberg

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a duplicate of an existing issue.
- [x] I assert that I have read the NixOS Code of Conduct and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/530906
