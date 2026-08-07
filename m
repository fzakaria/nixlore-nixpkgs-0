From: "PearGod" <PearGod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/eternal-terminal: Type=forking mis-tracks etserver --daemon; unit goes inactive while the server keeps running
Date: Fri, 07 Aug 2026 19:33:47 +0000
Message-ID: <550290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550290
X-GitHub-Login: PearGod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The `services.eternal-terminal` module runs `etserver --daemon` under
`Type=forking` with no `PIDFile=`:

https://github.com/NixOS/nixpkgs/blob/76e8955b8ab6c200bcc576ecda60d275b6413440/nixos/modules/services/networking/eternal-terminal.nix#L73-L89

`etserver` (6.2.11) daemonizes with a double fork. systemd adopts the
intermediate PID as the main PID, watches it exit 0, and marks the unit
**inactive (dead)** — while the real `etserver` keeps running, untracked
(it survives only because the module also sets `KillMode=process`, which
spares it from the cgroup sweep). Consequences:

* `systemctl is-active eternal-terminal.service` reports `inactive`
  even though the server is up and serving connections.
* `Restart=on-failure` is dead code — the unit "deactivated
  successfully", so a crash of the real daemon is never seen, and
  nothing restarts it.
* Monitoring/orchestration keyed on unit state is blind: the NixOS test
  driver's `wait_for_unit("eternal-terminal.service")` fails on an
  otherwise fully working config.
* The stale daemon still holds the port, outside the unit's control.

### Steps to reproduce

Minimal config:

```nix
services.eternal-terminal.enable = true;
```

Then `systemctl status eternal-terminal.service` → `inactive (dead)`,
while `ss -tlnp | grep 2022` shows `etserver` listening.

Self-contained reproduction of the same failure on any machine with the
package, mirroring the module's exact `serviceConfig`:

```console
# systemd-run --unit=et-forking-repro -p Type=forking -p Restart=on-failure -p KillMode=process \
    "$(nix build --print-out-paths nixpkgs#eternal-terminal)/bin/etserver" --port 12022 --daemon
```

Journal (unit goes inactive within the same second, daemon leaks):

```
Aug 07 12:32:15 dev-box systemd[1]: Starting [systemd-run] /nix/store/rn938k3iss2v4w9yk4wq40qpzvjs1s0v-eternal-terminal-6.2.11/bin/etserver --port 12022 --daemon...
Aug 07 12:32:15 dev-box systemd[1]: Started [systemd-run] /nix/store/rn938k3iss2v4w9yk4wq40qpzvjs1s0v-eternal-terminal-6.2.11/bin/etserver --port 12022 --daemon.
Aug 07 12:32:15 dev-box systemd[1]: et-forking-repro.service: Deactivated successfully.
Aug 07 12:32:15 dev-box systemd[1]: et-forking-repro.service: Unit process 1280920 (etserver) remains running after unit stopped.
```

```console
# systemctl is-active et-forking-repro.service
inactive
# ss -tlnp | grep 12022
LISTEN 0  32  0.0.0.0:12022  0.0.0.0:*  users:(("etserver",pid=1280920,fd=9))
```

### Expected behaviour

The unit stays `active` for the lifetime of the server, so unit state
is truthful, `Restart=on-failure` works, and `wait_for_unit` passes.

### Additional context

Verified fix (running on a live host, and passing
`wait_for_unit("eternal-terminal.service")` in a NixOS VM test):
run the server in the foreground under systemd instead of
double-forking —

```nix
systemd.services.eternal-terminal.serviceConfig = {
  Type = lib.mkForce "exec";
  ExecStart = lib.mkForce
    "${pkgs.eternal-terminal}/bin/etserver --port ${toString config.services.eternal-terminal.port} --logtostdout";
};
```

i.e. `Type=exec`, drop `--daemon`, add `--logtostdout`. As a side
benefit logs land in the journal instead of `etserver`'s own logfiles
under `/tmp`, and the `KillMode=process` workaround becomes
unnecessary. I plan to follow up with a PR making the module do this.

Related: #543927 (Update Request: eternal-terminal 6.2.11 → 7.0.0) —
independent of this: the mis-tracking is in the module's unit
definition, not the package version.

### Metadata

* NixOS 26.05.20260708.74cc63f (Yarara), nixpkgs `74cc63f702f7d60a557e152a57b40fb1fd0f72ac`; module unchanged on current master (`76e8955b8ab6c200bcc576ecda60d275b6413440`)
* `eternal-terminal` 6.2.11

### Notify maintainers

The module lists no maintainers (`meta.maintainers = [ ]`).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/550290
