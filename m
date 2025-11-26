From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: termbench-pro
Date: Wed, 26 Nov 2025 20:20:40 +0000
Message-ID: <465358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465358
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

I updated my flake and rebuilt. I don't know what is including this package in my config, I don't have it manually added. 

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.termbench-pro.x86_64-linux

### Relevant log output

```console
error: builder for '/nix/store/vi8f5iahk3n0zyi54d0fr91jm9aijg8p-termbench-pro-unstable-2025-01-01.drv' failed with exit code 1;
       last 25 log lines:
       >   The link interface of target "glaze::glaze" contains:
       >
       >     OpenSSL::SSL
       >
       >   but the target was not found.  Possible reasons include:
       >
       >     * There is a typo in the target name.
       >     * A find_package call is missing for an IMPORTED target.
       >     * An ALIAS target is missing.
       >
       > Call Stack (most recent call first):
       >   /nix/store/fxqnpbna6ql4aw0r2cvc9f75pawb6jlm-glaze-6.0.1/share/glaze/glazeConfig.cmake:1 (include)
       >   libtermbench/CMakeLists.txt:29 (find_package)
       >
       >
       > -- Generating done (0.0s)
       > CMake Warning:
       >   Manually-specified variables were not used by the project:
       >
       >     BUILD_TESTING
       >     CMAKE_C_COMPILER
       >     CMAKE_EXPORT_NO_PACKAGE_REGISTRY
       >
       >
       > CMake Generate step failed.  Build files cannot be regenerated correctly.
       For full logs, run:
        nix log /nix/store/vi8f5iahk3n0zyi54d0fr91jm9aijg8p-termbench-pro-unstable-2025-01-01.drv
error: 1 dependencies of derivation '/nix/store/vvydkmr06dn5bpx7gw2xz3d54ncp286k-contour-0.6.1.7494.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i0vw9kdxzm4jvz63n5f2srxys9ygd2jj-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/d7h12m11yahkbdnh975xdinv9rx1mbpq-contour-0.6.1.7494_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/52y35znzzw779vzcp1qdskpa2rf0g7h1-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/351x9dh3isyn3jpmr29vn8aa1sp6wr9n-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1jrh0ilqlkrkqkzdscafxi1ijbsig9ws-dbus-1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8y7cvlsn4gf3jyxv3wx33bmxgmzyjg16-unit-accounts-daemon.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fgqpzq599a1jkzx86wyzax5fipvh2pna-X-Restart-Triggers-polkit.drv' failed to build
error: 1 dependencies of derivation '/nix/store/v6v2lfcnf9w33l64w7l1pa0q4b4kj06m-system_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hp9f8wp8rasicsf32kk4b02bfninyj7q-man-cache.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8da6srgjy88wz3w10srzl4nma7nb56c8-nixos-system-eddie-26.05.20251126.bb813de.drv' failed to build
```

### Additional context

rebuilding with `nh` provides this tree:

```
┣━ Dependency Graph:
┃       ┌─ ⏸ man-cache waiting for 1 ⚠ 1 ⏵
┃    ┌─ ⏸ etc-man_db.conf
┃    │  ┌─ ⏵ nixos-configuration-reference-manpage_fish-completions ⏱ 4s (∅ 10s)
┃    ├─ ⏸ system_fish-completions
┃    │              ┌─ ⏵ python3.13-resampy-0.4.3 (pytestCheckPhase) ⏱ 5s (∅ 6s)
┃    │           ┌─ ⏸ python3.13-beets-2.5.1
┃    │           │  ┌─ ⏵ kicad-packages3d-c25dce5aad (installPhase) ⏱ 5s (∅ 1m34s)
┃    │           ├─ ⏸ kicad-9.0.5
┃    │           ├─ ⏵ nix-init-0.3.2 (unpackPhase) ⏱ 5s (∅ 50m55s)
┃    │           ├─ ⏵ openscad-unstable-2021.01-unstable-2025-10-27 (configurePhase) ⏱ 5s (∅ 14m22s)
┃    │        ┌─ ⏸ home-manager-path
┃    │     ┌─ ⏸ home-manager-generation
┃    │  ┌─ ⏸ unit-home-manager-emenel.service
┃    │  │     ┌─ ⏸ dbus-1 waiting for 1 ⚠ 1 ⏵
┃    │  │  ┌─ ⏸ X-Restart-Triggers-dbus-broker
┃    │  ├─ ⏸ unit-dbus-broker.service
┃    │  ├─ ⏸ unit-accounts-daemon.service waiting for 1 ⚠ 1 ⏵
┃    │  │           ┌─ ⚠ termbench-pro-unstable-2025-01-01 failed with exit code 1 after ⏱ 3s in configurePhase
┃    │  │        ┌─ ⏸ contour-0.6.1.7494
┃    │  │     ┌─ ⏸ system-path
┃    │  │  ┌─ ⏸ X-Restart-Triggers-polkit
┃    │  ├─ ⏸ unit-polkit.service
┃    ├─ ⏸ system-units
┃    ├─ ⏵ nvidia-x11-580.105.08-6.17.9 (unpackPhase) ⏱ 5s
┃ ┌─ ⏸ etc
┃ ├─ ⏵ linux-6.17.9-modules ⏱ 5s
┃ ⏸ nixos-system-eddie-26.05.20251126.bb813de
┣━━━ Builds
┗━ ∑ ⏵ 7 │ ✔ 6 │ ⏸ 62 │ ⚠ Exited after 1 build failures at 15:12:15 after 34s
Error:
   0: Failed to build configuration
   1: Command exited with status Exited(1)
```


### System metadata

fetching path input 'path:/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.8, NixOS, 25.11 (Xantusia), 25.11.20251123.ee09932`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/emenel/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/emenel/.config/guix/current/etc/xdg/nix/nix.conf:/home/emenel/.guix-home/profile/etc/xdg/nix/nix.conf:/home/emenel/.guix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/emenel/.nix-profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/home/emenel/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/emenel/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gr2f1x406db7yqymv5s9bml47shnyj7k-lix-2.94.0/share`
 - nixpkgs: `/nix/store/26wc3g7n8x5pnhlpsmkbxqf732kp4d9n-source`

### Notify maintainers

@moni-dz 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465358
