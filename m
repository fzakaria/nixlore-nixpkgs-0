From: "ETCaton" <ETCaton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage
Date: Wed, 19 Aug 2026 00:01:35 +0000
Message-ID: <554119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554119
X-GitHub-Login: ETCaton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Attempt to build `sage` on current `master`

`nix build --file . sage` / `nix-build -A sage`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/342618471

### Relevant log output
```console
../../../../store/rmjp1mv6s1f06m4nnd7i22iwlp1sb234-sage-with-env-10.9/bin/sage -t --long --warn-long 30.0 --random-seed=239214536640929670941302187480373238109 /nix/store/9qryi8sjgpb1rngmq86slf3a0jwvxpkd-sage-src-10.9/src/sage/tests/cmdline.py
**********************************************************************
File "/nix/store/9qryi8sjgpb1rngmq86slf3a0jwvxpkd-sage-src-10.9/src/sage/tests/cmdline.py", line 219, in sage.tests.cmdline
Failed example:
    with tempfile.TemporaryDirectory() as dir:  # long time
        name = 'sage_test_file.spyx'
        fullname = os.path.join(dir, name)
        with open(fullname, 'w') as F:
            _ = F.write("from cysignals.signals cimport *\n")
            _ = F.write("from sage.rings.integer cimport Integer\n")
            _ = F.write("cdef long i, s = 0\n")
            _ = F.write("sig_on()\n")
            _ = F.write("for i in range(5): s += i\n")
            _ = F.write("sig_off()\n")
            _ = F.write("print(Integer(s))")
        check_executable(["sage", fullname], pydebug_ignore_warnings=True)
        check_executable(["sage", name], cwd=dir, pydebug_ignore_warnings=True)
Expected:
    ('10\n', 'Compiling .../sage_test_file.spyx...\n', 0)
    ('10\n', 'Compiling sage_test_file.spyx...\n', 0)
Got:
    ('',
     'Compiling /nix/var/nix/builds/nix-49926-1658108265/tmpadp9r8jl/sage_test_file.spyx...\nTraceback (most recent call last):\n  File "/nix/store/rmjp1mv6s1f06m4nnd7i22iwlp1sb234-sage-with-env-10.9/bin/sage-run-cython", line 9, in <module>\n    s = load_cython(sys.argv.pop(1))\n  File "/nix/store/3qjbipx6ypkrl4x5ycwvqby2yjccc8mv-python3-3.14.7-env/lib/python3.14/site-packages/sage/repl/load.py", line 70, in load_cython\n    mod, dir = cython(str(name), compile_message=True, use_cache=True)\n               ~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File "/nix/store/3qjbipx6ypkrl4x5ycwvqby2yjccc8mv-python3-3.14.7-env/lib/python3.14/site-packages/sage/misc/cython.py", line 357, in cython\n    from distutils.log import set_verbosity\nModuleNotFoundError: No module named "distutils"\n',
     1)
    ('',
     'Compiling sage_test_file.spyx...\nTraceback (most recent call last):\n  File "/nix/store/rmjp1mv6s1f06m4nnd7i22iwlp1sb234-sage-with-env-10.9/bin/sage-run-cython", line 9, in <module>\n    s = load_cython(sys.argv.pop(1))\n  File "/nix/store/3qjbipx6ypkrl4x5ycwvqby2yjccc8mv-python3-3.14.7-env/lib/python3.14/site-packages/sage/repl/load.py", line 70, in load_cython\n    mod, dir = cython(str(name), compile_message=True, use_cache=True)\n               ~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^\n  File "/nix/store/3qjbipx6ypkrl4x5ycwvqby2yjccc8mv-python3-3.14.7-env/lib/python3.14/site-packages/sage/misc/cython.py", line 357, in cython\n    from distutils.log import set_verbosity\nModuleNotFoundError: No module named "distutils"\n',
     1)
**********************************************************************
1 item had failures:
   1 of 166 in sage.tests.cmdline
    [165 tests, 1 failure, 72.42s wall]
```
### Additional context

`linbox` builds clean but in trying to reproduce this often fails which obscures when this started, `jj bisect run --range 26.05..master -- bash -c 'nix-build -A sage` points to https://github.com/NixOS/nixpkgs/pull/514199

### System metadata
```
fetching path input 'path:/nix/store/s63crq0fdnlvgv84vgj64vy9wlksj18h-source'
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Lix, like Nix) 2.95.2
System type: aarch64-darwin
Additional system types: x86_64-darwin
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /Users/etcaton/.config/nix/nix.conf:/Users/etcaton/.nix-profile/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4dw2mganmnsxy31wyjll1vrn3gp5x345-lix-2.95.2/share`
 - nixpkgs: `/nix/store/s63crq0fdnlvgv84vgj64vy9wlksj18h-source`

```
### Notify maintainers

I can't ping teams: https://github.com/NixOS/nixpkgs/blob/ec2d622de0773551768cf98f3fc50cbcc003b9c5/pkgs/by-name/sa/sage/sage.nix#L66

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
GitHub: https://github.com/NixOS/nixpkgs/issues/554119
