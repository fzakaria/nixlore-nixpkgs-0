From: "coyotoid" <coyotoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tinycc: libtcc.pc contains unsubstituted output placeholders
Date: Mon, 30 Nov 2026 01:58:15 +0000
Message-ID: <595326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/595326
X-GitHub-Login: coyotoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

the `dev` output for tinycc (both in stable and unstable) contains invalid paths, any package built by Nix that gets libtcc flags from pkg-config fails at linktime with `impure path ... used in link`

### Steps to reproduce

```
$ nix-build --check https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz -A tinycc.dev --no-out-link
...
$ cat /nix/store/6d3lb4mrd7s2qgz18rf63i7w6kg9q823-tcc-0.9.27-unstable-2026-09-22-dev/lib/pkgconfig/libtcc.pc
includedir=/02qcpld1y6xhs5gz9bchpxaw0xdhmsp5dv88lh25r2ss44kh8dxz/include
libdir=/0sra2y18lr3h6j58qjm0w46yv36h1wjmilb09n8aimdpivdymscx/lib
prefix=/nix/store/2b6yz6m4611wa2hh7qakf2kyl7kxbiw8-tcc-0.9.27-unstable-2026-09-22
...
```

### Minimal reproducer

```nix

```

### Expected behaviour

the includedir and libdir variables should have the `/nix/store` prefix

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.63, NixOS, 26.05 (Yarara), 26.05.14234.f1e5c356f35d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lobo/.config/nix/nix.conf:/nix/store/g3qq72cm9vcn6yxkqqcg87pr7ajpfsbj-plasma-workspace-6.6.6/etc/xdg/nix/nix.conf:/nix/store/rw6n4s9j4pa5wv70pd4zaabz5nz2awb7-kglobalacceld-6.6.6/etc/xdg/nix/nix.conf:/nix/store/w8jypliq1n3l51avjk6y5n9wikmc8mvm-baloo-6.26.0/etc/xdg/nix/nix.conf:/home/lobo/.config/kdedefaults/nix/nix.conf:/home/lobo/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/lobo/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lobo/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lobo/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/nrv9lwz4as6ph0vxj13qd99fc6gd5fh9-lix-2.94.3/share`
 - nixpkgs: `/etc/nixos/nixpkgs`

### Notify maintainers

@onemoresuza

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
GitHub: https://github.com/NixOS/nixpkgs/issues/595326
