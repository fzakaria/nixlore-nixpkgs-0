From: "rlue" <rlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/services.romm: "No scan worker is listening, so the scan cannot be queued"
Date: Mon, 16 Nov 2026 22:07:49 +0000
Message-ID: <589196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589196
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

> [!WARNING]
> AI slop ahead: the following bug report was drafted by Claude and manually edited by the submitter.

`services.romm` runs only one Redis Queue worker, which listens on the `high`, `default`, and `low` queues. Since RomM 5.4, upstream enqueues library scans on a dedicated `scans` queue, and streaming teardowns on a dedicated `streaming` queue. Nothing in the module consumes either of them.

Before enqueuing a scan, RomM checks for a live worker on `scans` (`backend/endpoints/sockets/scan.py`, `_enqueue_scan` → `has_live_worker(scan_queue, …)`), so **every scan is refused**:

```
INFO: [RomM][scan] 🛑 No scan worker is listening, so the scan cannot be queued, ignoring request
```

Upstream's container `/init` starts three workers through `start_rq_worker()`:

| worker | queues | `--worker-class` |
|---|---|---|
| `rq_worker` | `high default low` | `handler.rq_worker.RomMWorker` |
| `rq_scan_worker` | `scans` | `handler.rq_worker.RomMWorker` |
| `rq_streaming_worker` | `streaming` | `handler.rq_worker.PreloadingWorker` |

All three are started with `--connection-class handler.redis_handler.RomMRedis --with-scheduler` (plus `--results-ttl` and `--logging_level`). The `romm-worker` wrapper in `pkgs/by-name/ro/romm/package.nix` passes neither flag. Upstream's `/init` notes that `--with-scheduler` is what releases delayed jobs, which is how the filesystem watcher's rescans wait out their delay, so I believe watcher-triggered rescans never run either.

### Steps to reproduce

1. Enable `services.romm` (5.4.1) with a library under `dataDir/library`.
2. Log in to the web UI and start a scan.
3. The scan is rejected immediately, and the message above is logged by `romm.service`.

### Expected behaviour

Scans are queued and processed, as in the upstream container image.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

Workaround: I added the two missing workers as extra units, and gave `romm-worker` upstream's flags. They clone the module's unit config:

```nix
systemd.services = let
  romm = config.services.romm.package;
  base = config.systemd.services.romm-scheduler;
  rqWorker = class: queues: lib.concatStringsSep " " ([
    "${romm.pythonEnv}/bin/rq worker"
    "--path ${romm}/share/romm/backend"
    "--worker-class handler.rq_worker.${class}"
    "--connection-class handler.redis_handler.RomMRedis"
    "--with-scheduler"
  ] ++ queues);
  # the replaced wrapper put p7zip on PATH
  workerPath = "PATH=${lib.makeBinPath [ pkgs.rahasher pkgs.p7zip ]}:/run/current-system/sw/bin";
  extraWorker = description: class: queues: {
    inherit description;
    inherit (base) wantedBy after requires;
    environment = removeAttrs base.environment [ "PATH" "LOCALE_ARCHIVE" "TZDIR" ];
    serviceConfig = removeAttrs base.serviceConfig [ "ExecStart" "Environment" ] // {
      ExecStart = rqWorker class queues;
      Environment = [ workerPath ];
    };
  };
in {
  romm-worker.serviceConfig = {
    ExecStart = lib.mkForce (rqWorker "RomMWorker" [ "high" "default" "low" ]);
    Environment = lib.mkForce [ workerPath ];
  };
  romm-scan-worker = extraWorker "RomM RQ scan worker" "RomMWorker" [ "scans" ];
  romm-streaming-worker = extraWorker "RomM RQ streaming worker" "PreloadingWorker" [ "streaming" ];
};
```

A proper fix would probably add `romm-scan-worker` and `romm-streaming-worker` wrappers in the package, or parameterize the queues, and give the module three worker units.

Possibly also related: `romm-scheduler` wraps `rqscheduler` (rq-scheduler). Upstream's `/init` instead uses `rq cron` for periodic tasks, and relies on `--with-scheduler` workers for delayed jobs. I haven't verified whether the scheduled tasks still fire under `rqscheduler`.

### System metadata

- system: `"aarch64-linux"`
- host os: `Linux 7.3.3, NixOS, 26.11 (Zokor), 26.11.20261111.d4f25a3`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.35.6`
- nixpkgs: `/nix/store/yxkqzvl5bf7knrh55lbl5xjxksq6ydmp-source`

### Notify maintainers

@denzonl @jk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/589196
