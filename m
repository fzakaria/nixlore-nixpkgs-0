From: "georgiosd" <georgiosd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/transmission: transmission-setup.service is never started, so a download-dir outside the state directory fails with 226/NAMESPACE
Date: Wed, 11 Nov 2026 21:50:11 +0000
Message-ID: <586924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/586924
X-GitHub-Login: georgiosd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

Since #484412 (commit 314c912811, "nixos/transmission: replace activationScript by a systemd unit"), the directories for `download-dir`, `incomplete-dir` and `watch-dir` are created by `transmission-setup.service` instead of an activation script. That unit has only `before = [ "transmission.service" ]` and `partOf = [ "transmission.service" ]`. Nothing pulls it in: it has no `wantedBy`/`requiredBy`, and `transmission.service` neither `wants` nor `requires` it. So it never runs.

With the default paths this is invisible, because `StateDirectory=` creates everything under `/var/lib/transmission` before the namespace is set up (and `nixos/tests/transmission.nix` uses only the defaults). With any of those directories outside the state directory, `BindPaths=` names a path that does not exist, and the daemon fails before `ExecStartPre=`:

```
transmission.service: Failed to set up mount namespacing: /srv/downloads/complete: No such file or directory
transmission.service: Failed at step NAMESPACE spawning /nix/store/…-transmission-prestart: No such file or directory
transmission.service: Control process exited, code=exited, status=226/NAMESPACE
```

Systems that ran the old activation script before upgrading already have the directories, which may be why this has not been reported.

### Steps to reproduce

On a fresh system (or with the directory removed):

```nix
services.transmission = {
  enable = true;
  downloadDirPermissions = "775";
  settings = {
    download-dir = "/srv/downloads/complete";
    incomplete-dir = "/srv/downloads/incomplete";
    incomplete-dir-enabled = true;
  };
};
```

`nixos-rebuild switch` reports `transmission.service` failed with the log above. `systemctl status transmission-setup` shows it inactive (dead), never started.

### Expected behaviour

`transmission-setup.service` runs before the daemon, creates the directories with `downloadDirPermissions`, and `transmission.service` starts.

### Suggested fix

Have the setup unit pulled in by the daemon, e.g. in the module:

```nix
systemd.services.transmission-setup = {
  before = [ "transmission.service" ];
  partOf = [ "transmission.service" ];
  requiredBy = [ "transmission.service" ];
  …
};
```

(equivalently `requires`/`after` on `transmission.service`). Extending `nixos/tests/transmission.nix` with a `download-dir` outside `/var/lib/transmission` would catch a regression. Locally, this override fixes it:

```nix
systemd.services.transmission = {
  requires = [ "transmission-setup.service" ];
  after = [ "transmission-setup.service" ];
};
```

### Additional context

The module on current `master` still has the same wiring.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.59, NixOS, 26.05 (Yarara), 26.05.20261108.ac588ef`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/7sa2x9c9566lfxkaxs36n3z4yayl5cy4-source`
 - `services.transmission.package = pkgs.transmission_4`, systemd 260.5

### Notify maintainers

@ju1m

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### AI disclosure

Per the automation/AI policy: this report was drafted with Claude Code (Claude Opus 5.5), which also traced the cause to the module source. I reviewed it before posting; the failure, the cause and the local override were verified on my system.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/586924
