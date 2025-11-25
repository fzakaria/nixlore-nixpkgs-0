From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: rustc
Date: Tue, 25 Nov 2025 15:46:44 +0000
Message-ID: <464967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464967
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. Include in system config
2. Run nix flake update
3. Run nixos-rebuild switch

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

-

### Relevant log output

```console
error: Cannot build '/nix/store/8w7604ypfhh657qc32y1r850924yywzi-rust-std-1.88.0-x86_64-unknown-linux-gnu.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4f0yaqfmfcxj1ik2x6q954yxdfydz6q5-rust-std-1.88.0-x86_64-unknown-linux-gnu
       Last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/h3yjvl38475za5ppxnsh1ffc2zkc0490-unknown
       > do not know how to unpack source archive /nix/store/h3yjvl38475za5ppxnsh1ffc2zkc0490-unknown
       For full logs, run:
         nix log /nix/store/8w7604ypfhh657qc32y1r850924yywzi-rust-std-1.88.0-x86_64-unknown-linux-gnu.drv
error: Cannot build '/nix/store/dgczl80wbza6pi47qjnzz30r5b9xns7z-rust-minimal-1.88.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ih77gj0dslpcbpqi35yl2ilpb717mzg7-rust-minimal-1.88.0
error: Cannot build '/nix/store/80nvp8a1rbcmkdq2ahi36fp54v6cyjw3-wezterm.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k13i03ikj9dk9f925i0hvppqjnvjykmx-wezterm
error: Cannot build '/nix/store/3i1507wyp797mpbhvb4ynb8w5nhr9b4j-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/40fsbsph8xiiv94fgw2n4fn4s56s61pl-system-path
error: Cannot build '/nix/store/iykgq68r4fgs2b06awg2lxk7vrdzzmyg-nixos-system-lear-25.11.20251122.050e09e.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jz6ffwj0db7vqjllgy8hn6g9zg24jk23-nixos-system-lear-25.11.20251122.050e09e
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/j/host-config-flakes/lear/#nixosConfigurations."lear".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```

### Additional context

The reason the package fails to build seems to be the lack of invocation of the nix equivalent of `tar -xvf /nix/store/h3yjvl38475za5ppxnsh1ffc2zkc0490-unknown`: the path points to a valid tarball containing the Rust tooling.

The output of `nix log /nix/store/8w7604ypfhh657qc32y1r850924yywzi-rust-std-1.88.0-x86_64-unknown-linux-gnu.drv`:
```
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/h3yjvl38475za5ppxnsh1ffc2zkc0490-unknown
do not know how to unpack source archive /nix/store/h3yjvl38475za5ppxnsh1ffc2zkc0490-unknown
```

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.53, NixOS, 25.11 (Xantusia), 25.11.20251019.5e2a59a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos"`
 - channels(j): `"nixos-22.11"`
 - nixpkgs: `/nix/store/7agp54mgffm9m1wc1kgmkm37pvy18qhf-source`



### Notify maintainers

No clue who maintains this.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464967
