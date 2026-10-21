From: "headblockhead" <headblockhead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: unifi
Date: Wed, 21 Oct 2026 18:51:48 +0000
Message-ID: <576949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576949
X-GitHub-Login: headblockhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

1. Attempt to build the the `unifi` package from the `nixos-unstable` branch of nixpkgs: `NIXPKGS_ALLOW_UNFREE=1 nix build github:nixos/nixpkgs/nixos-unstable#unifi --impure` on an `x86_64-linux` machine.
2. Observe that auto-patchelf fails to satisfy `libstdc++.so.6`.

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
(X1)~/nixos[master±+]$ nix build github:nixos/nixpkgs/02c087f3fe673c9e317f206a627cb6b910336dbe#unifi --impure
error: Cannot build '/nix/store/a5bm63hhfyb7y7bk4k78bjc7gw6mprwx-unifi-controller-10.6.106.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106
       Last 25 log lines:
       >           PosixPath('/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh/lib'),
       >           PosixPath('/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh/lib'),
       >           PosixPath('/nix/store/z7k98578dfzi6l3hsvbivzm7hfqlk0zc-set-source-date-epoch-to-latest.sh/lib'),
       >           PosixPath('/nix/store/89igyzp72y4ky0qyj4x5r52z84w203ki-strip.sh/lib'),
       >           PosixPath('/nix/store/0hy2nf8jpi8vyl93jn8djlg8b40m7ih0-systemd-262-dev/lib'),
       >           PosixPath('/nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib')],
       >  'paths': [PosixPath('/nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106')],
       >  'preserve_origin': False,
       >  'recursive': True,
       >  'relativize_rpath': False,
       >  'runtime_dependencies': [],
       >  'structured_logs': False}
       > searching for dependencies of /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_sdnotify_jni.so
       >     libsystemd.so.0 -> found: /nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib
       > setting RPATH to: /nix/store/fmg6kh4sx6ljgwqnxccc5j7y1ps572j5-systemd-262/lib
       > searching for dependencies of /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
       >     libstdc++.so.6 -> not found!
       >     libgcc_s.so.1 -> not found!
       > skipping /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/aarch64/libubnt_sdnotify_jni.so because its architecture (AArch64) differs from target (x64)
       > skipping /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/aarch64/libubnt_webrtc_jni.so because its architecture (AArch64) differs from target (x64)
       > auto-patchelf: 2 dependencies could not be satisfied
       > error: auto-patchelf could not satisfy dependency libstdc++.so.6 wanted by /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
       > error: auto-patchelf could not satisfy dependency libgcc_s.so.1 wanted by /nix/store/h8qz97fj4s2y090xpiil0ams4cb5fd7b-unifi-controller-10.6.106/lib/native/Linux/x86_64/libubnt_webrtc_jni.so
       > auto-patchelf failed to find all the required dependencies.
       > Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
       For full logs, run:
         nix log /nix/store/a5bm63hhfyb7y7bk4k78bjc7gw6mprwx-unifi-controller-10.6.106.drv
(X1)~/nixos[master±+]$
```

### Additional context

The problem can be fixed by adding `stdenv.cc.cc.lib` to the `buildInputs` for the unifi package.

The commit of nixos-unstable being used is the current latest: `02c087f3fe673c9e317f206a627cb6b910336dbe`.

The `--impure` flag has been used in the command line output to satisfy `NIXPKGS_ALLOW_UNFREE=1`, however building in pure mode produces an identical error.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.55, NixOS, 26.11 (Zokor), 26.11.20261020.02c087f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixos"`
 - channels(headb): `"nixgl"`
 - nixpkgs: `/nix/store/87lfqfz7mc5dm4w75qikxhd6lkr9jisr-source`

### Notify maintainers

@globin 
@Patryk27 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/576949
