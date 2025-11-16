From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ceph
Date: Sun, 16 Nov 2025 20:24:09 +0000
Message-ID: <462362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462362
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix build github:NixOS/nixpkgs#ceph`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313139569

### Relevant log output

```console
error: builder for '/nix/store/c5vpw685cb2frask21c0qqpvim8vvfn6-python3.11-aioquic-1.2.0.drv' failed with exit code 1;
       last 25 log lines:
       > adding 'aioquic/quic/logger.py'
       > adding 'aioquic/quic/packet.py'
       > adding 'aioquic/quic/packet_builder.py'
       > adding 'aioquic/quic/rangeset.py'
       > adding 'aioquic/quic/recovery.py'
       > adding 'aioquic/quic/retry.py'
       > adding 'aioquic/quic/stream.py'
       > adding 'aioquic/quic/congestion/__init__.py'
       > adding 'aioquic/quic/congestion/base.py'
       > adding 'aioquic/quic/congestion/cubic.py'
       > adding 'aioquic/quic/congestion/reno.py'
       > adding 'aioquic-1.2.0.dist-info/licenses/LICENSE'
       > adding 'aioquic-1.2.0.dist-info/METADATA'
       > adding 'aioquic-1.2.0.dist-info/WHEEL'
       > adding 'aioquic-1.2.0.dist-info/top_level.txt'
       > adding 'aioquic-1.2.0.dist-info/RECORD'
       > removing build/bdist.linux-x86_64/wheel
       > Successfully built aioquic-1.2.0-cp38-abi3-linux_x86_64.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for aioquic-1.2.0-cp38-abi3-linux_x86_64.whl
       >   - cryptography>=42.0.0 not satisfied by version 40.0.1
       >   - pyopenssl>=24 not satisfied by version 23.1.1
       For full logs, run 'nix log /nix/store/c5vpw685cb2frask21c0qqpvim8vvfn6-python3.11-aioquic-1.2.0.drv'.
error: 1 dependencies of derivation '/nix/store/zhn9pxqpsppicsnljwqxmh7w0srs2v4i-python3.11-pproxy-2.7.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9x83rv0vx6f87i95140vx76mi9q2q43l-python3.11-httpcore-1.0.9.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zd3z6ybxkq4yr204i7ia8sabv1v3pb4x-python3.11-httpx-0.28.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1swpgkf78jj7ngxksn8nl1nf374p6ssw-python3.11-proxy-py-2.4.10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ilwdc87jqzbvwz26jq5rkw6r05d2kv0b-python3.11-aiohttp-3.13.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vixibqv26ad63ka8hp2axx6rnvp0y8y6-python3.11-google-auth-2.41.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/a61vmiy3pyv290cpjajhm0fvg3bf6qfs-python3.11-aioresponses-0.7.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ph528y50my970ina1ff8pwm9ia5mhhs7-python3-3.11.14-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/m9z04y1xk957wi43iybgr9spf2rjim92-python3.11-kubernetes-18.20.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nybvc9y3g8c2nadmyr9f84l948j70v96-ceph-19.2.3.drv' failed to build
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.7, NixOS, 25.11 (Xantusia), 25.11.20251114.7b757e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lima/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lima/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lima/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lima/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lima/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/y6zz4ak4pb6k8fisxdhz04kriqqxfkhr-gnome-settings-daemon-48.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/jsm35mkk7kp6yd268rfwhp4f1bs0h397-lix-2.93.3/share`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/run/current-system/nixpkgs`

### Notify maintainers

@adevress @alexanderkjeldaas @johanot @krav @nh2 @benaryorg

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
GitHub: https://github.com/NixOS/nixpkgs/issues/462362
