From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: speedtest-tracker: scheduled tests are not shown in UI
Date: Fri, 05 Jun 2026 13:17:05 +0000
Message-ID: <528418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/528418
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

When the speedtest-tracker-scheduler.timer kicks in, the speedtest-tracker-scheduler.service is started and finished. But there is nothing shown in the UI. Same when I ran it manualy.

### Steps to reproduce

Wait for the timer to trigger the service.

### Expected behaviour

The result is shown in the UI.

### Screenshots

_No response_

### Relevant log output

```console
systemctl status speedtest-tracker-scheduler
○ speedtest-tracker-scheduler.service - Speedtest Tracker scheduler
     Loaded: loaded (/etc/systemd/system/speedtest-tracker-scheduler.service; linked; preset: ignored)
     Active: inactive (dead) since Fri 2026-06-05 15:00:52 CEST; 3min 3s ago
 Invocation: 6ff85e4380c2470daca1bb88ed3a0a0d
TriggeredBy: ● speedtest-tracker-scheduler.timer
    Process: 4991 ExecStart=/nix/store/49w9x1lrv2psnz73bg8ax1fi8594hfbb-speedtest-tracker-schedule-run.sh (code=exited, status=0/SUCCESS)
   Main PID: 4991 (code=exited, status=0/SUCCESS)
         IO: 130.9M read, 0B written
   Mem peak: 68.3M
        CPU: 537ms

Jun 05 15:00:52 dione systemd[1]: Starting Speedtest Tracker scheduler...
Jun 05 15:00:52 dione 49w9x1lrv2psnz73bg8ax1fi8594hfbb-speedtest-tracker-schedule-run.sh[4991]:   2026-06-05 15:00:52 Running [Callback] ......................... 2.65ms DONE
Jun 05 15:00:52 dione systemd[1]: speedtest-tracker-scheduler.service: Deactivated successfully.
Jun 05 15:00:52 dione systemd[1]: Finished Speedtest Tracker scheduler.
Jun 05 15:00:52 dione systemd[1]: speedtest-tracker-scheduler.service: Consumed 537ms CPU time over 781ms wall clock time, 68.3M memory peak, 130.9M read from disk.

and manual:
sh /nix/store/49w9x1lrv2psnz73bg8ax1fi8594hfbb-speedtest-tracker-schedule-run.sh

  2026-06-05 15:05:59 Running [Callback] ............................................................................................... 3.24ms DONE
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.6-2-pve, NixOS, 26.11 (Zokor), 26.11.20260531.331800d`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `not found`

### Notify maintainers

@katexochen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/528418
