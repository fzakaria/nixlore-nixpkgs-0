From: "johngalt" <johngalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre
Date: Fri, 24 Oct 2025 12:35:10 +0000
Message-ID: <455221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455221
X-GitHub-Login: johngalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Build calibre (currently version 8.12, tried 8.10 as well)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/310368258/nixlog/2

### Relevant log output
```console
calibre> -- Performing Test HAVE_STDATOMIC - Success
calibre> -- Found WrapAtomic: TRUE
calibre> -- Configuring done (1.7s)
calibre> CMake Error at CMakeLists.txt:8 (target_link_libraries):
calibre>   Target "headless" links to:
calibre>
calibre>     Qt::GuiPrivate
calibre>
calibre>   but the target was not found.  Possible reasons include:
calibre>
calibre>     * There is a typo in the target name.
calibre>     * A find_package call is missing for an IMPORTED target.
calibre>     * An ALIAS target is missing.
calibre>
calibre>
calibre>
calibre> -- Generating done (0.0s)
calibre> CMake Generate step failed.  Build files cannot be regenerated correctly.
calibre> Error while executing: cmake -S /build/calibre-8.10.0/src/calibre/headless
calibre>
calibre> Traceback (most recent call last):
calibre>   File "/build/calibre-8.10.0/setup.py", line 131, in <module>
calibre>     sys.exit(main())
calibre>              ~~~~^^
calibre>   File "/build/calibre-8.10.0/setup.py", line 116, in main
calibre>     command.run_all(opts)
calibre>     ~~~~~~~~~~~~~~~^^^^^^
calibre>   File "/build/calibre-8.10.0/setup/__init__.py", line 238, in run_all
calibre>     self.run_cmd(self, opts)
calibre>     ~~~~~~~~~~~~^^^^^^^^^^^^
calibre>   File "/build/calibre-8.10.0/setup/__init__.py", line 228, in run_cmd
calibre>     self.run_cmd(scmd, opts)
calibre>     ~~~~~~~~~~~~^^^^^^^^^^^^
calibre>   File "/build/calibre-8.10.0/setup/__init__.py", line 232, in run_cmd
calibre>     cmd.run(opts)
calibre>     ~~~~~~~^^^^^^
calibre>   File "/build/calibre-8.10.0/setup/build.py", line 512, in run
calibre>     self.build_headless()
calibre>     ~~~~~~~~~~~~~~~~~~~^^
calibre>   File "/build/calibre-8.10.0/setup/build.py", line 664, in build_headless
calibre>     self.check_call(cmd + ['-S', os.path.dirname(sources[0])])
calibre>     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
calibre>   File "/build/calibre-8.10.0/setup/build.py", line 623, in check_call
calibre>     subprocess.check_call(*args, **kwargs)
calibre>     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
calibre>   File "/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py", line 419, in check_call
calibre>     raise CalledProcessError(retcode, cmd)
calibre> subprocess.CalledProcessError: Command '['cmake', '-S', '/build/calibre-8.10.0/src/calibre/headless']' returned non-zero exit status 1.
error: Cannot build '/nix/store/0f0gfizvis41gx3f09xr8ha8xbamxn83-calibre-8.10.0.drv'.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11, NixOS, 25.11 (Xantusia), 25.11.20251009.0b4defa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/3mpwmcgcjld1jxr5r0allm3c0qkxvcfx-source`

### Notify maintainers

@pSub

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455221
