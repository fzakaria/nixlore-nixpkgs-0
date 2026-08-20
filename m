From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/incus: rebuild stops all instances despite softDaemonRestart (stop propagation via Requires=incus.socket)
Date: Thu, 20 Aug 2026 11:02:50 +0000
Message-ID: <554662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554662
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

With softDaemonRestart = true (the default), the incus-startup unit sets restartIfChanged = false and stopIfChanged = false so that a rebuild doesn't touch it. Its ExecStop runs incusd shutdown, which stops every instance on the host.

The unit also has requires = [ "incus.socket" ]:

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/virtualisation/incus.nix#L504

restartIfChanged/stopIfChanged only affect what switch-to-configuration does directly. They don't prevent systemd's own stop propagation: when a rebuild stops incus.socket (e.g. after changing virtualisation.incus.package), systemd also stops incus-startup.service as a required dependent. Its ExecStop then runs incusd shutdown and takes down all instances.

The activation output even prints NOT restarting the following changed units: incus-startup.service while the journal shows the unit being stopped via propagation one second earlier.

Hit this while switching a cluster member from incus to incus-lts: all 7 VMs on the node were shut down, one of them force-stopped after a hung unmount. The unit had no local drop-ins or overrides; systemctl show incus-startup listed Requires=system.slice incus.socket sysinit.target, so the socket dependency from the module is the only edge that explains the stop.

### Steps to reproduce

1. virtualisation.incus.enable = true;, default softDaemonRestart, at least one running instance
2. change virtualisation.incus.package (anything that makes the rebuild stop incus.socket)
3. nixos-rebuild switch
4. journal shows Stopping Incus Instances Startup/Shutdown..., followed by incusd stopping every instance

### Expected behaviour

Instances keep running across the daemon restart. incusd itself already handles this fine: it only shuts instances down on SIGPWR, and systemd sends SIGTERM with KillMode=process, so the qemu processes survive. Only the propagated stop of incus-startup kills them.

### Screenshots

_No response_

### Relevant log output

```console
# switch-to-configuration:
stopping the following units: incus.service, incus.socket
NOT restarting the following changed units: incus-startup.service

# journal, same second:
11:56:13 systemd[1]: Stopping Incus Instances Startup/Shutdown...
11:56:19 incusd[2725]: level=error msg="Failed to cleanly stop instance" err="Failed unmounting instance: ..." instance=vm1
11:56:45 incusd[2725]: level=warning msg="Failed shutting down instance, forcefully stopping" err="Failed shutting down instance, status is \"Running\": context deadline exceeded" instance=vm2
11:56:45 systemd[1]: incus-startup.service: Deactivated successfully.
11:56:45 systemd[1]: Stopped Incus Instances Startup/Shutdown.
```

### Additional context

Replacing the dependency with wants fixes it, ordering stays the same:

```
systemd.services.incus-startup = {
  requires = lib.mkForce [ ];
  wants = [ "incus.socket" ];
};
```

With this in place, systemctl stop incus.socket incus.service leaves incus-startup active and the qemu PIDs unchanged, and the socket comes back via socket activation. A real host shutdown is unaffected — all units get stopped anyway, and After=incus.service still makes incus-startup stop the instances while the daemon is up.

Can send a PR if wants is acceptable here.

AI Disclosure: I noticed the problem myself and came up with the workaround, though I did use AI to summarize it. Background: I wanted to test my understanding and see if it might just be a human error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `not found`

The affected host tracks nixos-unstable from a pin taken in May (hence 26.05pre-git). The requires edge is unchanged on current nixos-unstable (permalink above, channel revision from 2026-08-19).

### Notify maintainers

@adamcstephens 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554662
