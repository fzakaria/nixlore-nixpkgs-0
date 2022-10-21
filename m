From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-caller: just doesn't work at all
Date: Fri, 21 Oct 2022 20:27:31 +0000
Message-ID: <197114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197114
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Attempting to launch anything with `proton-call` from the `proton-caller` package produces an error along the following lines:

```
warning: using default common
info: Proton 7.0 not found, reindexing...
/home/sven/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-unruntime: line 162: /home/sven/.local/share/Steam/steamapps/common/SteamLinuxRuntime_soldier/pressure-vessel/bin/pressure-vessel-wrap: No such file or directory
proton-call: proton exited with: code: 127
```

The process then exits. Running it with `steam-run` *does* work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `proton-caller`
2. Ensure that the most recent Proton version is installed via Steam
3. `proton-call --run "/path/to/program.exe"`

### Expected behavior
Program should run in Proton.

### Screenshots
N/A

### Additional context
Likely caused by the usual problem of precompiled binaries not being runnable out of the box on NixOS - in this case, a Steam-provided binary.

### Notify maintainers
@Kho-Dialga 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.74, NixOS, 22.05 (Quokka), 22.05.3705.44fc3cb0973`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(sven): `""`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/197114
