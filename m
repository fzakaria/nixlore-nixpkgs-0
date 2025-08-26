From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python3Packages.coincurve
Date: Tue, 26 Aug 2025 09:55:32 +0000
Message-ID: <437068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437068
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build `python3Packages.coincurve`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/305904844

### Relevant log output
```console
error: Cannot build '/nix/store/2bl1r6zy53qxni6q1r3gkfnnbsi5fcj4-python3.13-coincurve-21.0.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/27hh4vlvyc3zylh7b8wd1r7smzaxsgqr-python3.13-coincurve-21.0.0
         /nix/store/xdyyybyaysigsj0cf8igczk2i67y1l34-python3.13-coincurve-21.0.0-dist
       Last 25 log lines:
       > Traceback (most recent call last):
       >   File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 389, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 373, in main
       >     json_out["return_val"] = hook(**hook_input["kwargs"])
       >                              ~~~~^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_in_process/_in_process.py", line 280, in build_wheel
       >     return _build_backend().build_wheel(
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
       >         wheel_directory, config_settings, metadata_directory
       >         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >     )
       >     ^
       >   File "/nix/store/yscqghpw9c912mlh7p1lrhgjpzr7cm27-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/build.py", line 58, in build_wheel
       >     return os.path.basename(next(builder.build(directory=wheel_directory, versions=['standard'])))
       >                             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/yscqghpw9c912mlh7p1lrhgjpzr7cm27-python3.13-hatchling-1.27.0/lib/python3.13/site-packages/hatchling/builders/plugin/interface.py", line 147, in build
       >     build_hook.initialize(version, build_data)
       >     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
       >   File "/build/source/hatch_build.py", line 34, in initialize
       >     raise RuntimeError(message)
       > RuntimeError: Expected exactly one LICENSE file in cffi distribution, got 0
       >
       > ERROR Backend subprocess exited when trying to invoke build_wheel
       For full logs, run:
         nix log /nix/store/2bl1r6zy53qxni6q1r3gkfnnbsi5fcj4-python3.13-coincurve-21.0.0.drv
```
### Additional context

Found while building electrum.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.1, NixOS, 25.11 (Xantusia), 25.11.20250819.2007595`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.30.2`
 - nixpkgs: `/nix/store/pxnx7dbr0pz3qpgw2r315wdbb00afdw7-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/437068
