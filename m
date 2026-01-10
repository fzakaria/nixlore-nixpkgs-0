From: "Leha44581" <Leha44581@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unigine-heaven
Date: Sat, 10 Jan 2026 08:56:50 +0000
Message-ID: <478672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478672
X-GitHub-Login: Leha44581
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Add the package to your config, run `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output

```console
❯ sudo nixos-rebuild switch --flake /etc/nixos#NixMachine
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
trace: evaluation warning: leha44581 profile: Setting lookAndFeel together with splashScreen or windowDecorations in
plasma-manager is not recommended since lookAndFeel themes often
override these settings. Consider setting each part in the lookAndFeel
theme manually.

error: hash mismatch in fixed-output derivation '/nix/store/xx18l4ca86z0ckqw9jfh8c1jd840mr0x-Unigine_Heaven-4.0.run.drv':
        likely URL: https://assets.unigine.com/d/Unigine_Heaven-4.0.run
         specified: sha256-G7AgSpvZsL2/L+I6oMMhKZBcs4cEAJi4FTMt2zlvNqc=
            got:    sha256-UtsuXe3VYh18K/qTa0gsCnzGmzBhYnjvGZUT1JTY45c=
error: 1 dependencies of derivation '/nix/store/7gb1fhv7dp18kq8xy8hsa8n35np7l80v-unigine-heaven-4.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/52gxqvfzhdm93qjhwcar0fvpjhk0vrbx-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njqas13nb9w1gpxql62bxcap8rqifkwm-unigine-heaven-4.0_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x7awsn3q5ndy7gghlbnsw0wazpy99n9z-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f4frl6wi8ww5cpx648skbylvkas4aqrj-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ban900sa7xy36366nqfp1fjpy4dbkkxd-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p2aw2k726iqka39z5d9rnbn6sl0hljml-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x4hlwz3krc8p8sdllc8nfz277lpyma1c-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h0y75y0b92n62lai08rzsmr2g2w9zdva-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/620kn6wz082km09505gi28cb6nkhldfx-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a6vm291m5xk470cpf2mxw6a5kbksfxfv-nixos-system-NixMachine-25.11.20260103.30a3c51.drv' failed to build
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/etc/nixos#nixosConfigurations."NixMachine".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

Hydra gave me an error 500 when i tried to look up this package, so i ain't got a clue

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 25.11 (Xantusia), 25.11.20260103.30a3c51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/leha44581/.config/nix/nix.conf:/nix/store/ps5z7q1n6anpc2bhm6darw61qamxdda3-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/4fy67smfl8wrzj9rck9kyh2pjz3v2xx7-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/np8l8351y8nlsf3ifxv5cx1yw5dsyf5n-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/nix/store/ps5z7q1n6anpc2bhm6darw61qamxdda3-plasma-workspace-6.5.4/etc/xdg/nix/nix.conf:/nix/store/4fy67smfl8wrzj9rck9kyh2pjz3v2xx7-kglobalacceld-6.5.4/etc/xdg/nix/nix.conf:/nix/store/np8l8351y8nlsf3ifxv5cx1yw5dsyf5n-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/leha44581/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/leha44581/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/leha44581/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/leha44581/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/leha44581/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/zp4ccr3fvndjx0dznjg7yf49xh68bdzw-lix-2.93.3/share`
 - nixpkgs: `/nix/store/65lvd2sgh752p580mk6016wdkk3w828j-source`


### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/478672
