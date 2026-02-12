From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nixosTests.miniflux
Date: Thu, 12 Feb 2026 22:50:36 +0000
Message-ID: <489950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/489950
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- ~~Unstable (26.05)~~ master

### Steps to reproduce

nix build -L .#nixosTests.miniflux

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
vm-test-run-miniflux> default # [  104.820259] systemd[1]: miniflux-dbsetup.service: Deactivated successfully.
vm-test-run-miniflux> default # [  104.821169] systemd[1]: Finished Miniflux database setup.
vm-test-run-miniflux> default # [  104.824058] systemd[1]: Starting Miniflux service...
vm-test-run-miniflux> default # [  104.944666] audit: type=1400 audit(1770935400.672:53): apparmor="DENIED" operation="file_perm" class="file" info="Failed name lookup - disconnected path" error=-13 profile="/nix/store/5gkq1wq6ciphr0xz6vbd9g1hyjpsv2mj-miniflux-2.2.16/bin/miniflux" name="run/postgresql/.s.PGSQL.5432" pid=1570 comm="miniflux" requested_mask="w" denied_mask="w" fsuid=64274 ouid=71
vm-test-run-miniflux> default # [  104.859561] miniflux[1570]: write unix @->/run/postgresql/.s.PGSQL.5432: write: permission denied
vm-test-run-miniflux> default # [  104.950652] audit: type=1400 audit(1770935400.672:54): apparmor="DENIED" operation="file_perm" class="file" info="Failed name lookup - disconnected path" error=-13 profile="/nix/store/5gkq1wq6ciphr0xz6vbd9g1hyjpsv2mj-miniflux-2.2.16/bin/miniflux" name="run/postgresql/.s.PGSQL.5432" pid=1570 comm="miniflux" requested_mask="w" denied_mask="w" fsuid=64274 ouid=71
vm-test-run-miniflux> default # [  104.867196] systemd[1]: miniflux.service: Main process exited, code=exited, status=1/FAILURE
vm-test-run-miniflux> default # [  104.867880] systemd[1]: miniflux.service: Failed with result 'exit-code'.
vm-test-run-miniflux> default # [  104.868600] systemd[1]: Failed to start Miniflux service.
```

### Additional context

I git bisected the issue to https://github.com/NixOS/nixpkgs/commit/efcd42d1bd8755589b48d3b7c24cad5384230b34 (linuxPackages: 6.12 -> 6.18) by @zowoq

I believe this is a apparmor or kernel issue. And miniflux is not at fault. It just works when apparmor is disabled.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.161, NixOS, 26.05 (Yarara), 26.05.20260208.d6c7193`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0
System type: x86_64-linux
Additional system types: aarch64-linux, i686-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/user/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/user/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/user/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/user/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/user/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/store/4n2gh29y4xarl0hipc71j7m8w7hdf74q-gnome-settings-daemon-49.1/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/azm88nn29hmfnrrmh1rv0wp32a7kvwmd-lix-2.94.0/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/gnf2ayqhb31qvgh1s9mg3aqaj9378cg7-source`

### Notify maintainers

miniflux maintainers: @rvolosatovs @benpye @emilylange @adamcstephens (
apparmor maintainers: @ju1m @thoughtpolice @LordGrimmauld 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/489950
