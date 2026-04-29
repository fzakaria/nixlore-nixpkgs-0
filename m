From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hotdoc: libclang/LLVM path discovery failure
Date: Wed, 29 Apr 2026 12:26:54 +0000
Message-ID: <514723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514723
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

While trying to build devdocs for orc 0.4.42, I encountered the following issue:
```
Running custom install script '/nix/store/vn448hbsgbh0ahk1bjv2l16f5lhambiq-meson-1.10.2/bin/meson --internal hotdoc --install orc-doc/html --docdir /nix/store/qlc7vs0h4g2xwv7g9gd4ycgk4qqkrhpd-orc-0.4.42/share/doc/orc/html --name orc --builddir /build/orc-0.4.42/build/doc /nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/bin/hotdoc run --conf-file orc-doc.json'
--- stdout ---
An unknown error happened while building the documentation and hotdoc cannot recover from it. Please report a bug with this error message and the steps to reproduce it

--- stderr ---
Traceback (most recent call last):
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/run_hotdoc.py", line 290, in execute_command
    app.parse_config(config)
    ~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/run_hotdoc.py", line 98, in parse_config
    self.project.parse_config(self.config, toplevel=True)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/core/project.py", line 286, in parse_config
    self.__create_extensions()
    ~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/core/project.py", line 244, in __create_extensions
    ext = ext_class(self.app, self)
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/extensions/c/c_extension.py", line 626, in __init__
    self.scanner = ClangScanner(self.app, self.project, self)
                   ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/extensions/c/c_extension.py", line 125, in __init__
    clang_libdir = get_clang_libdir()
  File "/nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/lib/python3.13/site-packages/hotdoc/extensions/c/c_extension.py", line 118, in get_clang_libdir
    return subprocess.check_output([LLVM_CONFIG, '--libdir']).strip().decode()
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py", line 1862, in _execute_child
    and os.path.dirname(executable)
        ~~~~~~~~~~~~~~~^^^^^^^^^^^^
  File "<frozen posixpath>", line 178, in dirname
TypeError: expected str, bytes or os.PathLike object, not bool

FAILED: install script '/nix/store/vn448hbsgbh0ahk1bjv2l16f5lhambiq-meson-1.10.2/bin/meson --internal hotdoc --install orc-doc/html --docdir /nix/store/qlc7vs0h4g2xwv7g9gd4ycgk4qqkrhpd-orc-0.4.42/share/doc/orc/html --name orc --builddir /build/orc-0.4.42/build/doc /nix/store/g5ax65pzfmkzpd6v03gzh640anbjimgy-hotdoc-0.17.4/bin/hotdoc run --conf-file orc-doc.json' failed with exit code 1.
```
### Steps to reproduce

- Check out #514056
- Build orc with `buildDevDoc = true`
- Observe build failure

### Expected behaviour

- hotdoc discovers libclang/LLVM paths correctly

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

Most likely fixed by #431131.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.23, NixOS, 26.05 (Yarara), 26.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.95.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: <redacted>
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/4x8cv5517sxqdbbx7jshbc4bdxampsx9-lix-2.95.1/share`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qmqfjcv57sha8g976zqycdkvairb461j-source`

### Notify maintainers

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
GitHub: https://github.com/NixOS/nixpkgs/issues/514723
