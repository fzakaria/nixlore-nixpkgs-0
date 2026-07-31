From: "LuNeder" <LuNeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.yoyo-migrations
Date: Fri, 31 Jul 2026 20:48:38 +0000
Message-ID: <547896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/547896
X-GitHub-Login: LuNeder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Install a package that depends on python314Packages.yoyo-migrations or python313Packages.yoyo-migrations

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/339777390

### Relevant log output
```console
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: yoyo
Traceback (most recent call last):
  File [35m"<string>"[0m, line [35m1[0m, in [35m<module>[0m
    import sys; import importlib; [31mlist[0m[1;31m(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))[0m
                                  [31m~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"<string>"[0m, line [35m1[0m, in [35m<lambda>[0m
    import sys; import importlib; list(map(lambda mod: [31mimportlib.import_module[0m[1;31m(mod)[0m, sys.argv[1:]))
                                                       [31m~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^[0m
  File [35m"/nix/store/gxzhl7aaiid7zp3y47jqqiq7zg5mqpwp-python3-3.14.6/lib/python3.14/importlib/__init__.py"[0m, line [35m88[0m, in [35mimport_module[0m
    return [31m_bootstrap._gcd_import[0m[1;31m(name[level:], package, level)[0m
           [31m~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1406[0m, in [35m_gcd_import[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1371[0m, in [35m_find_and_load[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m1342[0m, in [35m_find_and_load_unlocked[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m938[0m, in [35m_load_unlocked[0m
  File [35m"<frozen importlib._bootstrap_external>"[0m, line [35m759[0m, in [35mexec_module[0m
  File [35m"<frozen importlib._bootstrap>"[0m, line [35m491[0m, in [35m_call_with_frames_removed[0m
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/__init__.py"[0m, line [35m27[0m, in [35m<module>[0m
    from yoyo.connections import get_backend
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/connections.py"[0m, line [35m23[0m, in [35m<module>[0m
    from yoyo.backends import get_backend_class
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/backends/__init__.py"[0m, line [35m1[0m, in [35m<module>[0m
    from yoyo.backends.base import DatabaseBackend
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/backends/base.py"[0m, line [35m32[0m, in [35m<module>[0m
    from yoyo import internalmigrations
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/internalmigrations/__init__.py"[0m, line [35m8[0m, in [35m<module>[0m
    from . import v2
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/internalmigrations/v2.py"[0m, line [35m7[0m, in [35m<module>[0m
    from yoyo.migrations import get_migration_hash
  File [35m"/nix/store/vj55cbf3r7cc9vjla1jjgn59gs08dv5i-python3.14-yoyo-migrations-8.2.0/lib/python3.14/site-packages/yoyo/migrations.py"[0m, line [35m34[0m, in [35m<module>[0m
    import pkg_resources
[1;35mModuleNotFoundError[0m: [35mNo module named 'pkg_resources'[0m
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.36, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/kfs4nfy1705ksbn0gv15ls921cc90h2z-source`

### Notify maintainers

@prusnak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/547896
