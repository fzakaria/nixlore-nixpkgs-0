From: "zackelan" <zackelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: prometheus-libvirt-exporter: missing meta.mainProgram attribute causes failure to start on NixOS
Date: Sun, 25 Jan 2026 21:44:52 +0000
Message-ID: <483772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483772
X-GitHub-Login: zackelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

enabling `services.prometheus.exporters.libvirt` on NixOS fails because the output binary is `libvirt-exporter` but [the NixOS module](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/monitoring/prometheus/exporters/libvirt.nix#L23) calls `getExe' which causes it to expect `prometheus-libvirt-exporter` as the binary name.

### Steps to reproduce

- add `services.prometheus.exporters.libvirt.enable = true;` to `configuration.nix`
- run `nixos-rebuild test`

### Expected behaviour

the systemd service should start

### Screenshots

_No response_

### Relevant log output
```console
Jan 25 13:15:56 zinc (exporter)[1748160]: prometheus-libvirt-exporter.service: Unable to locate executable '/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter': No such file or directory
Jan 25 13:15:56 zinc (exporter)[1748160]: prometheus-libvirt-exporter.service: Failed at step EXEC spawning /nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter: No such file or directory
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Main process exited, code=exited, status=203/EXEC
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Failed with result 'exit-code'.
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Scheduled restart job, restart counter is at 2.
Jan 25 13:15:56 zinc systemd[1]: Started prometheus-libvirt-exporter.service.
Jan 25 13:15:56 zinc (exporter)[1748192]: prometheus-libvirt-exporter.service: Unable to locate executable '/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter': No such file or directory
Jan 25 13:15:56 zinc (exporter)[1748192]: prometheus-libvirt-exporter.service: Failed at step EXEC spawning /nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter: No such file or directory
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Main process exited, code=exited, status=203/EXEC
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Failed with result 'exit-code'.
Jan 25 13:15:56 zinc nixos[1747786]: switching to system configuration /nix/store/ni0y2yijv37zfc4v6c1lvmnkcn3hvgcf-nixos-system-zinc-25.11.4137.72ac591e7370 failed (status 4)
Jan 25 13:15:56 zinc systemd[1]: nixos-rebuild-switch-to-configuration.service: Main process exited, code=exited, status=4/NOPERMISSION
Jan 25 13:15:56 zinc systemd[1]: nixos-rebuild-switch-to-configuration.service: Failed with result 'exit-code'.
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Scheduled restart job, restart counter is at 3.
Jan 25 13:15:56 zinc systemd[1]: Started prometheus-libvirt-exporter.service.
Jan 25 13:15:56 zinc (exporter)[1748201]: prometheus-libvirt-exporter.service: Unable to locate executable '/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter': No such file or directory
Jan 25 13:15:56 zinc (exporter)[1748201]: prometheus-libvirt-exporter.service: Failed at step EXEC spawning /nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter: No such file or directory
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Main process exited, code=exited, status=203/EXEC
Jan 25 13:15:56 zinc systemd[1]: prometheus-libvirt-exporter.service: Failed with result 'exit-code'.
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Scheduled restart job, restart counter is at 4.
Jan 25 13:15:57 zinc systemd[1]: Started prometheus-libvirt-exporter.service.
Jan 25 13:15:57 zinc (exporter)[1748205]: prometheus-libvirt-exporter.service: Unable to locate executable '/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter': No such file or directory
Jan 25 13:15:57 zinc (exporter)[1748205]: prometheus-libvirt-exporter.service: Failed at step EXEC spawning /nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter: No such file or directory
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Main process exited, code=exited, status=203/EXEC
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Failed with result 'exit-code'.
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Scheduled restart job, restart counter is at 5.
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Start request repeated too quickly.
Jan 25 13:15:57 zinc systemd[1]: prometheus-libvirt-exporter.service: Failed with result 'exit-code'.
Jan 25 13:15:57 zinc systemd[1]: Failed to start prometheus-libvirt-exporter.service.
```
### Additional context

running `nixos-rebuild test` prints this warning:
```
evaluation warning: getExe: Package "prometheus-libvirt-exporter-2.3.3" does not have the meta.mainProgram attribute. We'll assume that the main program has the same name for now, but this behavior is deprecated, because it leads to surprising errors when the assumption does not hold. If the package has a main program, please set `meta.mainProgram` in its definition to make this warning go away. Otherwise, if the package does not have a main program, or if you don't control its definition, use getExe' to specify the name to the program, such as lib.getExe' foo "bar".
```
this shows the mismatch between the actual binary and what the systemd service expects:
```
> systemctl show prometheus-libvirt-exporter.service | grep ExecStart=
ExecStart={ path=/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter ; argv[]=/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/bin/prometheus-libvirt-exporter --web.listen-address 0.0.0.0:9177 --libvirt.uri qemu:///system ; ignore_errors=no ; start_time=[Sun 2026-01-25 13:15:57 PST] ; stop_time=[Sun 2026-01-25 13:15:57 PST] ; pid=1748205 ; code=exited ; status=203 }
```
```
> tree /nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/
/nix/store/zr7ixarda4mz25jchdsajz8clnj94r8h-prometheus-libvirt-exporter-2.3.3/
└── bin
    └── libvirt-exporter

2 directories, 1 file
```
as far as I can tell, the package itself is built correctly, this is within `nix-shell -p prometheus-libvirt-exporter`:
```
[nix-shell:~]$ libvirt-exporter --help
usage: libvirt_exporter [<flags>]

Prometheus metrics exporter for libvirt

Flags:
  --help                        Show context-sensitive help (also try --help-long and --help-man).
  --web.listen-address=":9177"  Address to listen on for web interface and telemetry.
  --web.telemetry-path="/metrics"
                                Path under which to expose metrics.
  --libvirt.uri="qemu:///system"
                                Libvirt URI from which to extract metrics.
  --version                     Show application version.
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.65, NixOS, 25.11 (Xantusia), 25.11.4137.72ac591e7370`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/nwbr6isrb4s3gki4q52r2s2xw0bzqy66-nixos-25.11/nixos`

### Notify maintainers

@farcaller

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/483772
