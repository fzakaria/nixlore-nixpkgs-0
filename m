From: "Gaulent" <Gaulent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: imgui: patch failure in version 1.91.3 (affects cemu)
Date: Fri, 24 Apr 2026 11:24:33 +0000
Message-ID: <513061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513061
X-GitHub-Login: Gaulent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

The package imgui fails to build on the latest unstable channel due to a patch incompatibility. The patch 0001-imgui-allow-installing-into-split-outputs.patch fails to apply to the source code of imgui version 1.91.3.

This breakage propagates to downstream dependencies, specifically preventing cemu from building.

### Steps to reproduce

Steps to reproduce the behavior:

Use a recent nixpkgs unstable flake/channel.

Try to build cemu or imgui directly:

Bash
nix build nixpkgs#imgui

### Expected behaviour

The imgui package should apply all patches successfully and build without errors, allowing its dependencies (like cemu) to be compiled and installed correctly.

### Screenshots

_No response_

### Relevant log output

```console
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
error: Cannot build '/nix/store/2706z259a2savbbqvs2if5cj1aw6zscx-system-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4q85z1w83dy09zycmmf11iwsfaz9d9g5-system-path
error: Cannot build '/nix/store/9fm301nklrinnnh17pfz6ahpipb4rwnc-nixos-system-GAULENT-LAPTOP-26.05.20260409.4c1018d.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/4b4m3kzcx82n8vhczp9z9f1qkpgzbc8d-nixos-system-GAULENT-LAPTOP-26.05.20260409.4c1018d
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.21, NixOS, 26.05 (Yarara), 26.05.20260409.4c1018d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/anvdcc2arw7kqrvwnidvhw6ypkkvws68-source`

### Notify maintainers

@SomeoneSerge 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513061
