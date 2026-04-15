From: "dzuberi" <dzuberi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cemu
Date: Wed, 15 Apr 2026 05:29:09 +0000
Message-ID: <510173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510173
X-GitHub-Login: dzuberi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

1. update nixpkgs-unstable
2. cemu in environment.systemPackages
3. nixos-rebuild switch

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
`nixos-rebuild switch` output:

error: Cannot build '/nix/store/fbglwv9lj1qqm88p7i24b6asvy5sl8d0-source-patched.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/wl159847ybi68rgwc0nld4gypl64aqg8-source-patched
       Last 12 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/3rsnxw8s86m2v8ry5k7q97h0drbp82pq-source
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/d08k11hnmi8yxlzbrjwkpn2zb4ip5psi-0001-imgui-allow-installing-into-split-outputs.patch
       > patching file ports/imgui/CMakeLists.txt
       > Hunk #2 succeeded at 176 (offset 20 lines).
       > Hunk #3 succeeded at 214 (offset 20 lines).
       > Hunk #4 succeeded at 263 (offset 20 lines).
       > Hunk #5 FAILED at 261.
       > Hunk #6 succeeded at 325 (offset 24 lines).
       > 1 out of 6 hunks FAILED -- saving rejects to file ports/imgui/CMakeLists.txt.rej
       For full logs, run:
         nix log /nix/store/fbglwv9lj1qqm88p7i24b6asvy5sl8d0-source-patched.drv
error: Cannot build '/nix/store/wqdd3w4bg28xhbzk3jgx2akx9al4yav1-imgui-1.91.3.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9zrgipvww9c8bzgqhrrsc67sjncplb68-imgui-1.91.3-lib
         /nix/store/krk64p1pnh2iiqpigbzr4zllqsz3wgk8-imgui-1.91.3
error: Cannot build '/nix/store/aajfkmac383izrkwkfp20w5r4cr8zmvs-cemu-2.6.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4sv0a4f41prr050w6l1a1q01cm49v3xk-cemu-2.6
error: Cannot build '/nix/store/2clnwkw2vfigknw40bf5k00q4s4dhwj7-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ic7cn16zpl7q06dd2chriawb7n5wis1d-system-path
error: Cannot build '/nix/store/yriv4dn10p6417hv6vfcpx44zha44b84-nixos-system-nixos-26.05.20260409.4c1018d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/ib6ja2hlf4pabbsqxwnh7a211dp0qqvc-nixos-system-nixos-26.05.20260409.4c1018d


`nix log /nix/store/fbglwv9lj1qqm88p7i24b6asvy5sl8d0-source-patched.drv` output:

Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/3rsnxw8s86m2v8ry5k7q97h0drbp82pq-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/d08k11hnmi8yxlzbrjwkpn2zb4ip5psi-0001-imgui-allow-installing-into-split-outputs.patch
patching file ports/imgui/CMakeLists.txt
Hunk #2 succeeded at 176 (offset 20 lines).
Hunk #3 succeeded at 214 (offset 20 lines).
Hunk #4 succeeded at 263 (offset 20 lines).
Hunk #5 FAILED at 261.
Hunk #6 succeeded at 325 (offset 24 lines).
1 out of 6 hunks FAILED -- saving rejects to file ports/imgui/CMakeLists.txt.rej
```

### Additional context

Version from `flake.lock`:
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1775423009,
        "narHash": "sha256-vPKLpjhIVWdDrfiUM8atW6YkIggCEKdSAlJPzzhkQlw=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "68d8aa3d661f0e6bd5862291b5bb263b2a6595c9",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

I tried `nix-store --gc` to see if something was polluting the build but it did not solve the failure. Also, removing `cemu` from environment.systemPackages allows my build to complete, so I believe this is a legitimate bug. I did not see significant changes to the derivations for `cemu` or `imgui` since my last update so it is possible that I am incorrect. This is my first time filing an issue in nixpkgs, so apologies if this is frivolous.

### System metadata

```
- system: `"x86_64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`
 ```

### Notify maintainers

@zhaofengli @baduhai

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
GitHub: https://github.com/NixOS/nixpkgs/issues/510173
