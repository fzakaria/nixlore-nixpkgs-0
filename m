From: "rokokol" <rokokol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/comfyui: add dataDir option
Date: Sun, 16 Aug 2026 11:24:18 +0000
Message-ID: <553291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553291
X-GitHub-Login: rokokol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #552971

`services.comfyui` wrote `/var/lib/comfyui` into the server flags, `preStart` and the service user's home, with no option to change it. ComfyUI's state is mostly multi-GB checkpoints, so putting it on another disk is a common need — and today that takes a bind mount over the state directory plus `mkForce` on `User`/`Group`, because `ProtectHome = "tmpfs"` and `ProtectSystem = "strict"` (correctly) keep the unit out of any other path.

**1. `append extraArgs after the module's own arguments`.** The module defined its flags inside `services.comfyui.extraArgs` — the option users write to. List definitions are concatenated and the module's landed last, so user flags lost instead of winning. The command line is now built from a private list with `extraArgs` appended, and `ExecStart` is byte-identical when `extraArgs` is empty.

**2. `add dataDir option`.** Defaults to `/var/lib/comfyui`, feeds `--base-directory`, `--database-url`, `preStart` and `users.users.comfyui.home`. The default branch keeps `StateDirectory=`; any other path gets a `systemd.tmpfiles` rule plus `BindPaths=`.

**Why `BindPaths=` and not `ReadWritePaths=`.** `StateDirectory=` only takes a name relative to `/var/lib`, so it cannot express another path, and with `ProtectSystem = "strict"` the unit has nowhere else to write. The obvious `ReadWritePaths=` is not merely insufficient — under `ProtectHome = "tmpfs"` it is a silent data loss, which I checked on a live systemd rather than assuming:
```
ProtectSystem=strict ProtectHome=tmpfs ReadWritePaths=<dir under /home>  → unit exits 0, file is not there
ProtectSystem=strict ProtectHome=tmpfs BindPaths=<same dir>              → file is there
```
The write lands in the tmpfs mounted over `/home` and disappears with the namespace. `man systemd.exec` matches: with `ProtectHome=tmpfs`, directories are made visible again via `BindPaths=`/`BindReadOnlyPaths=`, and `BindPaths=` is read-write on its own, so no `ReadWritePaths=` is needed alongside it.

**How this was verified.** I have built ComfyUI on this machine, but only with local workarounds, so I do not offer that as evidence that anything here works and the build checkbox below stays unticked. What I did run: a full NixOS configuration evaluated for `dataDir` of `/var/lib/comfyui`, `/srv/comfyui` and a path under `/home`. The default emits no tmpfiles rule and no `BindPaths=`, the other two emit both with mode `0700`, `--database-url` keeps its four slashes, and with `serviceConfig.User`/`Group` forced to something else the tmpfiles rule follows them. The namespace behaviour quoted above comes from `systemd-run` on a running system.

**Not included, deliberately:**

- no release note — the module has never been part of a release (absent from `nixos-25.11`), so the option ships in the same release as the module itself
- no NixOS test — `nixos/tests/comfyui.nix` does not exist on master, it is added by #550095. Adding the same file here would guarantee a conflict; I would rather add a `dataDir` case to that test once it lands
- #550095 touches the same lines (`preStart`, the argument list) and hardcodes `/var/lib/comfyui` in its model symlinks. Whichever lands first, I will rebase on it

## Things done

- Built on platform:
  - [ ] x86_64-linux (it builds here only with local workarounds, so I am not claiming it; verified by evaluation and by live systemd probes, see above)
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

*This summary was assisted by Claude Code (claude-opus-5); the commands quoted above were run on my own machine and I have reviewed the result.*

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553291
base-commit: 46d8e77059554cc2bf4fe35a005715f32d72f5b6
