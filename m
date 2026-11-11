From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/config/sysfs: restart setters atomically on switch
Date: Wed, 11 Nov 2026 16:18:57 +0000
Message-ID: <586792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586792
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

`boot.kernel.sysfs` runs one `nixos-sysfs@<path>.service` instance per
configured attribute, triggered by a `PathExistsGlob` path unit. Path
units re-trigger their service when it stops: per systemd.path(5), when
the service triggered by a path unit terminates, "monitored paths are
checked immediately again, and the service accordingly restarted
instantly".

When an attribute definition changes, `switch-to-configuration` stops
the active setter instances before `daemon-reload` and starts them again
only after it (stop+start is the default split path for changed units).
In that window the still-loaded old path unit instantly restarts the
just-stopped instance with the still-loaded old definition, rewriting
the old attribute value. The later start is then a no-op because the
instance is active again (`Type=oneshot`, `RemainAfterExit=yes`), so the
new value silently never takes effect until the unit is restarted again
— in practice, at the next reboot.

`stopIfChanged = false` routes changed instances through a single
restart job instead, which is only queued after `daemon-reload` and
cannot be interleaved by the watcher. The unit has no `ExecStop` and no
associated sockets, so the usual downside of a restart instead of
stop+start doesn't apply here (cf. the no-`ExecStop` part of the
reasoning for `nix-daemon.service` in `nixos/modules/programs/lix.nix`).

Observed on two machines: the journal shows a setter instance being
stopped and re-started within the same second, before the
daemon-reload line. In a controlled switch to a generation that enables
an attribute, the disabled value was written back to that attribute.
The change has been running on both machines for a month.

The switch log contrast (also visible in the VM test):
```
# before (stop+start split path; the watcher re-triggers in between):
stopping the following units: nixos-sysfs@....service, ...
reloading the following units: dbus-broker.service
starting the following units: nixos-sysfs@....service, ...

# after (single restart job after the reload):
reloading the following units: dbus-broker.service
restarting the following units: nixos-sysfs@....service, ...
```
## Testing

- extended `nixos/tests/sysfs.nix` with a specialisation that changes an
  attribute and asserts the new value after
  `switch-to-configuration switch`
- with this change: `nix build -A nixosTests.sysfs` passes locally
- with the new test but without the module change: the new subtest
  fails — after the switch, the attribute still holds its old value
- the rendered `nixos-sysfs@.service` unit differs from before by
  exactly one line (`X-StopIfChanged=false` in `[Service]`)

*This change and the test were prepared with assistance from an LLM
coding agent (OpenCode, ZhipuAI GLM-5.3); the behavior and test results
were reviewed and verified by the submitter.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586792
base-commit: 0973f30150f8c959aaf7222c5f9d30b93c92c2c8
