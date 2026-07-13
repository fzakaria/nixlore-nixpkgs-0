From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/frr: systemd fails to register successful reload
Date: Mon, 13 Jul 2026 16:28:09 +0000
Message-ID: <541524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541524
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

after activating a new nixos config, frr gets reloaded:
```
systemd[1]: Reloading FRRouting...
watchfrr[990]: [NG1AJ-FP2TQ] Terminating on signal
frrinit.sh[1702650]: Stopped watchfrr
frrinit.sh[1702650]: Starting watchfrr with command: '  /nix/store/fhshxxypdh8cwh …
watchfrr[1702665]: [T83RR-8SM5G] watchfrr 10.6.1 starting: vty@0
watchfrr[1702665]: [QDG3Y-BY5TN] mgmtd state -> up : connect succeeded
watchfrr[1702665]: [QDG3Y-BY5TN] zebra state -> up : connect succeeded
watchfrr[1702665]: [QDG3Y-BY5TN] ospfd state -> up : connect succeeded
watchfrr[1702665]: [QDG3Y-BY5TN] staticd state -> up : connect succeeded
watchfrr[1702665]: [KWE5Q-QNGFC] all daemons up, doing startup-complete notify
frrinit.sh[1702650]: Started watchfrr
```
but systemctl says it is still stopping and kills the fine processes with -9 two minutes later
```
systemd[1]: frr.service: State 'stop-sigterm' timed out. Killing.
systemd[1]: frr.service: Killing process 1702665 (watchfrr) with signal SIGKILL.
systemd[1]: frr.service: Killing process 1044 (mgmtd) with signal SIGKILL.
systemd[1]: frr.service: Killing process 1046 (zebra) with signal SIGKILL.
systemd[1]: frr.service: Killing process 1051 (ospfd) with signal SIGKILL.
systemd[1]: frr.service: Killing process 1062 (staticd) with signal SIGKILL.
systemd[1]: frr.service: Main process exited, code=killed, status=9/KILL
systemd[1]: frr.service: Failed with result 'timeout'.
systemd[1]: frr.service: Consumed 5min 53.556s CPU time over 6d 19h 23min 48.035s wall clock time, …
systemd[1]: frr.service: Scheduled restart job immediately on client request, restart counter is at 1.
systemd[1]: Starting FRRouting...
```


### Steps to reproduce

It seems that this happens only when switching configurations

### Expected behaviour

It should register the successful reload instead and not hard restart the service a second time

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.38, NixOS, 26.05 (Yarara), 26.05.20260713.7425895`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(fd): `""`
 - channels(root): `""`
 - nixpkgs: `/nix/store/0sh89qf9a51g3w6s2ij603ansl9xkvqc-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/541524
