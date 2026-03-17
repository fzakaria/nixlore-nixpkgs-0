From: "GrootProgrammer" <GrootProgrammer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: glances
Date: Tue, 17 Mar 2026 12:28:55 +0000
Message-ID: <500713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500713
X-GitHub-Login: GrootProgrammer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix run nixpkgs#glances --system aarch64-linux`
fails

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/324064421

### Relevant log output

```console
error: Cannot build '/nix/store/5hk4pjgffjpnknsgmz749qv060g9l2j1-glances-4.5.0.5.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/1khb6iyy3r9q61x2grhnav44vqb94y18-glances-4.5.0.5
         /nix/store/rrrw529lss1cm4ar5qn53pjg49db5x8v-glances-4.5.0.5-dist
       Last 25 log lines:
       >     ret = fct(*args, **kw)
       >           ^^^^^^^^^^^^^^^^
       > glances/plugins/ip/__init__.py:127: in update
       >     stats = self.get_stats_for_local_input(stats)
       >             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > glances/plugins/ip/__init__.py:140: in get_stats_for_local_input
       >     if self.get_first_ip(stats):
       >        ^^^^^^^^^^^^^^^^^^^^^^^^
       > glances/plugins/ip/__init__.py:90: in get_first_ip
       >     stats['address'], stats['mask'] = get_ip_address()
       >                                       ^^^^^^^^^^^^^^^^
       > glances/globals.py:733: in get_ip_address
       >     stats = psutil.net_if_stats()
       >             ^^^^^^^^^^^^^^^^^^^^^
       > /nix/store/j890dmz3n5as1j54bvib7rzb7kixhhg4-python3.13-psutil-7.2.1/lib/python3.13/site-packages/psutil/__init__.py:2283: in net_if_stats
       >     return _psplatform.net_if_stats()
       >            ^^^^^^^^^^^^^^^^^^^^^^^^^^
       > /nix/store/j890dmz3n5as1j54bvib7rzb7kixhhg4-python3.13-psutil-7.2.1/lib/python3.13/site-packages/psutil/_pslinux.py:1005: in net_if_stats
       >     duplex, speed = cext.net_if_duplex_speed(name)
       >                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       > E   OSError: [Errno 25] Inappropriate ioctl for device (originated from ioctl(SIOCETHTOOL))
       > =========================== short test summary info ============================
       > ERROR tests/test_api.py - OSError: [Errno 25] Inappropriate ioctl for device (originated from ioctl(S...
       > !!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
       > ======================= 10 deselected, 1 error in 23.71s =======================
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.47, NixOS, 26.05 (Yarara), 26.05.20260313.c06b4ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"nixos-26.05pre940249.00c21e4c93d9"`
 - nixpkgs: `/nix/store/2dq7fygjqxv4k5173kr1b6vimi38jjsb-source`

### Notify maintainers

@k0ral 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/500713
