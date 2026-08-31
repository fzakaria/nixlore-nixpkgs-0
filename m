From: "sellig3002" <sellig3002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: switch-to-configuration-ng: transient units in failed state (e.g. podman healthchecks) wrongly fail activation
Date: Mon, 31 Aug 2026 20:26:15 +0000
Message-ID: <558533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/558533
X-GitHub-Login: sellig3002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`switch-to-configuration` (the `-ng` Rust implementation) reports activation as
failed (exit code 4) whenever **any** systemd unit on the system is in the
`failed` state at the end of the switch — including *transient* units that it
does not manage, such as the healthcheck `<container-id>-<hash>.service` units
that podman creates.

A podman healthcheck's very first run happens moments after the container
starts, before the service inside is ready, so that transient unit is briefly
`failed`. `switch-to-configuration` catches it during its final scan and exits
non-zero, even though the container becomes healthy and the switch actually
succeeded. Under deploy-rs this triggers an automatic rollback of a
perfectly good deployment.

This is the same category the code already excludes for `.scope` units — units
"created and managed by third-party services via the systemd dbus API" — but
transient `.service` units aren't excluded.

Report drafted with LLM assistance (Claude Code, Claude Opus 4.8); reproduced, verified, and reviewed by me.

### Steps to reproduce

1. Define an oci-container with a healthcheck that isn't ready instantly, e.g.:
   ```nix
   virtualisation.oci-containers.containers.db = {
     image = "postgres:16";
     environment.POSTGRES_PASSWORD = "x";
     extraOptions = [ "--health-cmd=pg_isready -U postgres" ];
   };
2. nixos-rebuild switch (which restarts the container).
3. Observe, despite the container coming up healthy:
warning: the following units failed: <container-id>-<hash>.service
   and a non-zero (4) exit status from switch-to-configuration.

### Expected behaviour

Transient units that switch-to-configuration does not manage should not cause
activation to be reported as failed, the same way .scope units are already
ignored.

### Screenshots

_No response_

### Relevant log output

```console
the following new units were started: ..., podman-immich-database.service, ...
warning: the following units failed: 5b64c0ae…-600c9df1405f50ce.service

× 5b64c0ae…-600c9df1405f50ce.service - [systemd-run] …/podman-5.8.6/bin/.podman-wrapped healthcheck run 5b64c0ae…
     Active: failed (Result: exit-code) since Mon 2026-08-29 20:39:56 CEST
    Process: … ExecStart=…/.podman-wrapped healthcheck run 5b64c0ae… (code=exited, status=1/FAILURE)

podman[…]: container health_status 5b64c0ae… (image=ghcr.io/immich-app/postgres:…, name=immich-database, health_status=starting, health_failing_streak=1)
```

### Additional context

In pkgs/by-name/sw/switch-to-configuration-ng/src/main.rs (current master):

- get_active_units() lists all units with no filter
  (list_units_by_patterns(Vec::new(), Vec::new())).
- In the "Print failed and new units" block, any unit with
  state == "failed" is pushed into failed_units, which forces
  exit_code = 4.
- A few lines below, .scope units are explicitly skipped with the comment:
  "Ignore scopes since they are not managed by this script but rather created
  and managed by third-party services via the systemd dbus API."

One possible fix, mirroring that existing .scope exclusion: skip units whose
Transient property is true in the failed-unit check. 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.42, NixOS, 26.11 (Zokor), 26.11.20260816.e5bdc4a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/rd49sb5is1wap50ifnlm5amjpabwbdk1-source`

### Notify maintainers

cc @jmbaur 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/558533
