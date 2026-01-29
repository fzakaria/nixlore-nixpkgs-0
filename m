From: "m0gg" <m0gg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/libvirtd: restarting/stopping libvirtd triggers `libvirt-guests.sh stop`
Date: Thu, 29 Jan 2026 21:11:06 +0000
Message-ID: <485136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485136
X-GitHub-Login: m0gg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Stopping or restarting the service `libvirtd` causes domains to be suspended or shutdown. This behaviour is different from other distributions, unexpected and unneccesary.

### Steps to reproduce

1. launch domain/guest via libvirt
2. restart/stop libvirt service
3. watch domains/guests go down

### Expected behaviour

domains/guests should continue to run w/ or w/o libvirtd

### Screenshots

_No response_

### Relevant log output

```console
Jan 29 21:35:56 palme5 systemd[1]: Stopping libvirt guests suspend/resume service...
Jan 29 21:35:56 palme5 libvirt-guests.sh[11950]: Gäste auf default URI werden verarbeitet:
Jan 29 21:35:56 palme5 libvirt-guests.sh[11944]: lf-nixos
Jan 29 21:35:56 palme5 libvirt-guests.sh[11963]: Gäste auf default URI werden beendet...
Jan 29 21:35:56 palme5 libvirt-guests.sh[11980]: Starten Abschaltung auf Gast: lf-nixos
Jan 29 21:35:57 palme5 libvirt-guests.sh[11944]: Warten dass Gäste 1 abschalten, 300 Sekunden übrig
Jan 29 21:35:57 palme5 libvirt-guests.sh[11997]: Abschaltung von Gast lf-nixos abgeschlossen.
Jan 29 21:35:57 palme5 systemd[1]: libvirt-guests.service: Deactivated successfully.
Jan 29 21:35:57 palme5 systemd[1]: Stopped libvirt guests suspend/resume service.
Jan 29 21:35:57 palme5 systemd[1]: Stopping libvirt legacy monolithic daemon...
Jan 29 21:35:57 palme5 systemd[1]: libvirtd.service: Deactivated successfully.
Jan 29 21:35:57 palme5 systemd[1]: libvirtd.service: Unit process 10140 (dnsmasq) remains running after unit stopped.
Jan 29 21:35:57 palme5 systemd[1]: libvirtd.service: Unit process 10141 (dnsmasq) remains running after unit stopped.
Jan 29 21:35:57 palme5 systemd[1]: Stopped libvirt legacy monolithic daemon.
Jan 29 21:35:57 palme5 systemd[1]: libvirtd.service: Consumed 3.519s CPU time, 195.4M memory peak, 141.5M read from disk, 2.2M written to disk, 3K incoming IP traffic, 2.9K outgoing IP traffic.
```

### Additional context

This behaviour was introduced by cb4d104bafe40d21ac1d59b0f3c5c39bc9ef04ef

The intention was to:
> Ensure that VMs get properly suspended (or shutdown) instead of "pulling the plug" on them.

The commit should be reverted. It introduces unexpected behaviour (shutdown/suspening running guests) and is not neccessary in the first place. Proper shutdown of running guests is indeed triggered by stopping `libvirt-guests.service` - but that service already is stopped during system shutdown.  
That's also what it's intended for. Shutting down domains on host shutdown - but not on libvirtd shutdown.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.66, NixOS, 25.11 (Xantusia), 25.11.20260122.078d69f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/ws6jqxhhvy2nzjqmp7h8a1546ygrsfk6-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/485136
