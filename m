From: "Stefan-Rankovic" <Stefan-Rankovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/ollama: ollama-model-loader sometimes fails
Date: Wed, 12 Aug 2026 20:33:23 +0000
Message-ID: <552033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/552033
X-GitHub-Login: Stefan-Rankovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

The systemd service `ollama-model-loader.service` fails when I rebuild my system with `warning: the following units failed: ollama-model-loader.service`.

### Steps to reproduce

1. Paste this configuration to a file tracked by Git:
```nix
services.ollama = {
enable = true;
loadModels = [ ];
syncModels = true;
};
```
2. Rebuild

### Expected behaviour

The rebuild finishes successfully and any models that previously existed on the system are deleted.

### Screenshots

_No response_

### Relevant log output

```console
❯ systemctl status --no-pager -l ollama-model-loader
● ollama-model-loader.service - Download ollama models in the background
     Loaded: loaded (/etc/systemd/system/ollama-model-loader.service; enabled; preset: ignored)
     Active: activating (auto-restart) (Result: exit-code) since Wed 2026-08-12 22:25:01 CEST; 40s ago
 Invocation: 16141198f62e47c7844720dce9b502cb
    Process: 77339 ExecStart=/nix/store/d8s69qa1xkzzdw925ffbyf6h36jl457d-unit-script-ollama-model-loader-start/bin/ollama-model-loader-start (code=exited, status=123)
   Main PID: 77339 (code=exited, status=123)
         IP: 1K in, 1.4K out
         IO: 0B read, 0B written
   Mem peak: 15M
        CPU: 50ms
```

### Additional context

I suspect this is due to there being some sort of `modelsToInstall = builtins.concatStringsSep " " config.services.ollama.loadModels;` (or something similar) somewhere that doesn't handle the case where `loadModels` is an empty list. It passes that string to `ollama-model-loader-start` which requires at least one model.

### System metadata

fetching path input 'path:/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.35, NixOS, 26.11 (Zokor), 26.11.20260810.2fcb964`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/stefan/.config/nix/nix.conf:/nix/store/ys8173a2s1d23s1kkaqqal4j2i4wql8r-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/stefan/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/stefan/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/stefan/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/stefan/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/s5ahnp6nbksw0cg539bn9bnizki3gjz7-lix-2.95.2/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/v3q54nkmkyvlrqihq7gjqpmsgan83049-source`

### Notify maintainers

@onny 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/552033
