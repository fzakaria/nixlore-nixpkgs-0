From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia-container-toolkit: Failed to start Container Device Interface (CDI) for Nvidia generator
Date: Mon, 30 Mar 2026 09:29:52 +0000
Message-ID: <504939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/504939
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The `nvidia-container-toolkit-cdi-generator.service` fails to start.

### Steps to reproduce

`nh os switch`

### Expected behaviour

The `nvidia-container-toolkit-cdi-generator.service` starts normally.

### Screenshots

_No response_

### Relevant log output

```console
× nvidia-container-toolkit-cdi-generator.service - Container Device Interface (CDI) for Nvidia generator
     Loaded: loaded (/etc/systemd/system/nvidia-container-toolkit-cdi-generator.service; enabled; preset: ignored)
     Active: failed (Result: exit-code) since Mon 2026-03-30 11:14:18 EET; 1min 5s ago
   Duration: 1min 14.757s
 Invocation: e9c5c8e8041548deadb43a7093e52d4e
    Process: 50127 ExecStart=/nix/store/lmxi7w1pdwjd7fjxrbfqaq78pvjpir82-nvidia-cdi-generator/bin/nvidia-cdi-generator (code=exited, status=1/FAILURE)
   Main PID: 50127 (code=exited, status=1/FAILURE)
         IP: 0B in, 0B out
         IO: 52K read, 0B written
   Mem peak: 34.6M
        CPU: 41ms

Mar 30 11:14:18 MohamedDesktopNixOS systemd[1]: Starting Container Device Interface (CDI) for Nvidia generator...
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: time="2026-03-30T11:14:18+02:00" level=info msg="Using /nix/store/hqqglqjdp28cbww20d9lbd495bl5pk5k-nvidia-x11-595.58.03-6.19.10/lib/libnvidia-ml.so.595.58.03"
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: time="2026-03-30T11:14:18+02:00" level=info msg="Using /nix/store/hqqglqjdp28cbww20d9lbd495bl5pk5k-nvidia-x11-595.58.03-6.19.10/lib/libnvidia-sandboxutils.so.595.58.03"
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: ERROR: init 243 result=9time="2026-03-30T11:14:18+02:00" level=warning msg="Failed to init nvsandboxutils: ERROR_NVML_LIB_CALL; ignoring"
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: time="2026-03-30T11:14:18+02:00" level=warning msg="Could not determine driver version: libnvsandboxutils is not available\nfailed to initialize nvml: Driver/library version mismatch"
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: time="2026-03-30T11:14:18+02:00" level=info msg="Auto-detected mode as 'nvml'"
Mar 30 11:14:18 MohamedDesktopNixOS nvidia-cdi-generator[50144]: time="2026-03-30T11:14:18+02:00" level=error msg="failed to generate CDI spec: failed to create device CDI specs: failed to construct device spec generators: failed to initialize NVML: Driver/library version mismatch"
Mar 30 11:14:18 MohamedDesktopNixOS systemd[1]: nvidia-container-toolkit-cdi-generator.service: Main process exited, code=exited, status=1/FAILURE
Mar 30 11:14:18 MohamedDesktopNixOS systemd[1]: nvidia-container-toolkit-cdi-generator.service: Failed with result 'exit-code'.
Mar 30 11:14:18 MohamedDesktopNixOS systemd[1]: Failed to start Container Device Interface (CDI) for Nvidia generator.
```

### Additional context

_No response_

### System metadata

fetching path input 'path:/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.9, NixOS, 26.05 (Yarara), 26.05.20260328.8110df5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/mohamed/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/mohamed/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/mohamed/.nix-profile/etc/xdg/nix/nix.conf:/home/mohamed/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/mohamed/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/mohamed/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/lz6sb2q4g0slrrqjic71garimk3rim6k-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/8ywqcanm1ggrrzl2fx22j6zd6gdl9x2w-lix-2.95.1/share`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/dj9rm8vy5k06wsy0793xa5q9whlf1rv5-source`

### Notify maintainers

@cpcloud @christoph-heiss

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
GitHub: https://github.com/NixOS/nixpkgs/issues/504939
