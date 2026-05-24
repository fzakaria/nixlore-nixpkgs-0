From: "kalishxern" <kalishxern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: scx_full: scx_lavd and scx_bpfland fail to load BPF program on Linux 7.0.10
Date: Sun, 24 May 2026 04:21:13 +0000
Message-ID: <523534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523534
X-GitHub-Login: kalishxern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

services.scx with scx_full 1.1.1 fails to start on Linux 7.0.10 (from nixpkgs-master). Both scx_lavd and scx_bpfland fail with Failed to load BPF program due to hw_pressure not being found in kernel BTF.

### Steps to reproduce

Use boot.kernelPackages = pkgs-master.linuxPackages_latest (Linux 7.0.10)
Enable services.scx = { enable = true; scheduler = "scx_lavd"; extraArgs = ["--performance"]; };
Boot the system
Check systemctl status scx.service

### Expected behaviour

scx_lavd (or any scx scheduler) loads successfully and takes over CPU scheduling.

### Screenshots

_No response_

### Relevant log output

```console
libbpf: extern (var ksym) 'hw_pressure': not found in kernel BTF
libbpf: failed to load BPF skeleton 'bpf_bpf': -EINVAL
Error: Failed to load BPF program
Caused by:
    Invalid argument (os error 22)
```

### Additional context

libbpf: btf: type [124167]: invalid referenced type ID 124693
libbpf: failed to load module [autofs4]'s BTF object #2: -EINVAL

scx_bpfland also fails with the same Failed to load BPF program error, confirming this affects the entire scx_full 1.1.1 package on Linux 7.0.x.

scx_full version: 1.1.1
Kernel: Linux 7.0.10 (nixpkgs-master linuxPackages_latest)
NixOS: 26.05
Architecture: x86_64
CPU: AMD A10-7700K (Kaveri)
The hw_pressure BTF symbol appears to have changed or moved in Linux 7.0.x or idk I'm NOT technical enough to know

### System metadata


[yuda@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.20260521.f83fc3c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/1hb1glkkpl6vjjpfrwzmvjyvhcyqfxfk-source`


[yuda@nixos:~]$ 


### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/523534
