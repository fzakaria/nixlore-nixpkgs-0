From: "ThwyIgo" <ThwyIgo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/dbus: dbus-broker makes system unbootable
Date: Tue, 05 May 2026 13:59:49 +0000
Message-ID: <516874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516874
X-GitHub-Login: ThwyIgo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

https://github.com/NixOS/nixpkgs/pull/512050 Made dbus-broker the default dbus implementation. I updated my system today and it couldn't reach graphical target anymore.
Setting `services.dbus.implementation` to `"dbus"` makes everything works again.

I really don't know why this happens, but looking at journalctl, I see this error message, which isn't present in a sucessful system initialization log:
```
mai 05 09:53:24 Thiago-ambulante systemd[1]: Started D-Bus System Message Bus.
░░ Subject: Unidade dbus-broker.service concluiu a inicialização
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ A unidade dbus-broker.service concluiu a inicialização.
░░ 
░░ The start-up result is done.
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1669]: ERROR launcher_run_child @ ../src/launch/launcher.c +344: No such file or directory
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]: ERROR service_add @ ../src/launch/service.c +1011: Transport endpoint is not connected
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]:       launcher_add_services @ ../src/launch/launcher.c +823
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]:       launcher_run @ ../src/launch/launcher.c +1437
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]:       run @ ../src/launch/main.c +152
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]:       main @ ../src/launch/main.c +178
mai 05 09:53:24 Thiago-ambulante dbus-broker-launch[1664]: Exiting due to fatal error: -107
mai 05 09:54:54 Thiago-ambulante systemd[1]: Failed to query API bus instance ID, not deserializing subscriptions: Transport endpoint is not connected
mai 05 09:54:54 Thiago-ambulante systemd[1]: dbus-broker.service: Main process exited, code=exited, status=1/FAILURE
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ An ExecStart= process belonging to unit dbus-broker.service has exited.
░░ 
░░ The process' exit code is 'exited' and its exit status is 1.
mai 05 09:54:54 Thiago-ambulante systemd[1]: dbus-broker.service: Failed with result 'exit-code'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ 
░░ The unit dbus-broker.service has entered the 'failed' state with result 'exit-code'.
```
I'm also adding the full journalctl log of that boot attempt in this issue.
[journalctl-broker-error.log](https://github.com/user-attachments/files/27403556/journalctl-broker-error.log)

### Steps to reproduce

1. Update my system with `sudo nix flake update --flake /etc/nixos/` and `sudo nixos-rebuild --flake /etc/nixos boot && reboot`.
2. That's it.

### Expected behaviour

My system boots just fine.

### Screenshots

https://github.com/user-attachments/assets/612200c4-cfe2-4ac0-be27-9759c107cf3d

### Relevant log output
```console

```
### Additional context

My PC has a Nvidia graphics card. I don't know how relevant that is, but I'm leaving my config here anyway:
```nix
services.xserver.videoDrivers = [ "nvidia" ];
hardware.nvidia.open = true;
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.26, NixOS, 26.05 (Yarara), 26.05.20260430.15f4ee4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.6`
 - nixpkgs: `/nix/store/wjfxdzblindbl9sp2hbwhi4iyh5jh348-source`

### Notify maintainers

@jtojnar @peterhoeg @r-vdp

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
GitHub: https://github.com/NixOS/nixpkgs/issues/516874
