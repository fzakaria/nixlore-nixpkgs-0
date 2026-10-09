From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] protontricks: disable test requiring unprivileged user namespaces
Date: Fri, 09 Oct 2026 00:25:10 +0000
Message-ID: <571929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571929
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my latest personal-config nixpkgs-bump I ran into a build failure for `protontricks`: https://github.com/MattSturgeon/nix-config/actions/runs/37854729105/job/113576174075#step:6:8818
```
error: Cannot build '/nix/store/1bmy2glxpypl8kxl9admpnwbq2lzxfb4-protontricks-1.15.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gp1sc4rmfffgp99fsanbz6w44k07p7v6-protontricks-1.15.0-dist
         /nix/store/rividcbx5763045qmydm3knzqh39xcmk-protontricks-1.15.0
       Last 25 log lines:
       >                     # _after_ kill() is required to collect that and add it
       >                     # to the exception.
       >                     exc.stdout, exc.stderr = process.communicate()
       >                 else:
       >                     # POSIX _communicate already populated the output so
       >                     # far into the TimeoutExpired exception.
       >                     process.wait()
       >                 raise
       >             except:  # Including KeyboardInterrupt, communicate handled that.
       >                 process.kill()
       >                 # We don't call process.wait() as .__exit__ does that for us.
       >                 raise
       >             retcode = process.poll()
       >             if check and retcode:
       > >               raise CalledProcessError(retcode, process.args,
       >                                          output=stdout, stderr=stderr)
       > E               subprocess.CalledProcessError: Command '['/nix/store/bvlwvsmhdyxrvr07svnyss8hcamn84ir-steam-run-1.0.0.87/bin/steam-run', '/sbin/ldconfig', '-XNv']' returned non-zero exit status 1.
       >
       > /nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/subprocess.py:578: CalledProcessError
       > ------------------------------ Captured log setup ------------------------------
       > DEBUG    protontricks:steam.py:664 Loading appinfo.vdf in /build/pytest-of-nixbld/pytest-0/test_get_runtime_library_paths0/home/fakeuser/.steam/steam/appcache/appinfo.vdf
       > DEBUG    protontricks:steam.py:681 appinfo.vdf has magic number b'(DV\x07'
       > =========================== short test summary info ============================
       > FAILED tests/test_util.py::test_get_runtime_library_paths - subprocess.CalledProcessError: Command '['/nix/store/bvlwvsmhdyxrvr07svnyss...
       > ======================== 1 failed, 192 passed in 20.35s ========================
       For full logs, run:
         nix log /nix/store/1bmy2glxpypl8kxl9admpnwbq2lzxfb4-protontricks-1.15.0.drv
```
I was unable to reproduce this locally; after some investigation it turned out that using `steam-run` within the build was the issue. `steam-run` uses bubblewrap, which requires unprivileged user namespaces, which are disabled by Ubuntu 24.04's Apparmor policy by default.

`test_get_runtime_library_paths` was [added during the 1.15.0 update](https://github.com/Matoking/protontricks/compare/1.14.1...1.15.0#diff-0dcbadaa6c70afb6fea041dec04bb89c3cc7fe201fb7c3185a669efa49769f28R419).

IIUC, it is best practice to skip tests that require bubblewrap in the build-sandbox, to avoid such cases where a derivation can be built on some hosts and not others.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571929
base-commit: 9a32621949da0bca6e842f17b49fd34cfc31a428
