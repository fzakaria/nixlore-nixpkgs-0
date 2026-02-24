From: "OldUser101" <OldUser101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: calibre
Date: Tue, 24 Feb 2026 23:33:39 +0000
Message-ID: <493843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493843
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Build calibre (version 8.16.2)

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/322273228

### Relevant log output
```console
Using udevCheckHook
Running phase: qmakePrePhase
Running phase: qtPreHook
Running phase: unpackPhase
unpacking source archive /nix/store/rd46j9g4jy0jllc9brdljp7ws1qrkp37-calibre-8.16.2.tar.xz
source root is calibre-8.16.2
setting SOURCE_DATE_EPOCH to timestamp 1764993169 of file "calibre-8.16.2/update-on-ox"
Running phase: patchPhase
applying patch /nix/store/f8s3hfx2g9vp1b00gvix1ra4wxsldr98-0001-only-plugin-update.patch
patching file src/calibre/gui2/update.py
applying patch /nix/store/vzzrr4dh6fba6hs95zxzf5nl37ik1qrn-0007-Hardening-Qt-code.patch
patching file setup/build.py
Hunk #2 succeeded at 751 (offset 1 line).
applying patch /nix/store/ifg7h1kx2d7qcq9akmmx0h2vw5l5qv5j-CVE-2026-25635.patch
patching file src/calibre/ebooks/chm/reader.py
applying patch /nix/store/9w26l7b99p0ziwg446fg99sbg8c0j6sb-CVE-2026-25636.1.patch
patching file src/calibre/ebooks/conversion/plugins/epub_input.py
patching file src/calibre/utils/filenames.py
Hunk #1 succeeded at 641 (offset 10 lines).
applying patch /nix/store/xi7259rmj55viga6figw9ivfkh0k8nhb-CVE-2026-25636.2.patch
patching file src/calibre/ebooks/conversion/plugins/epub_input.py
applying patch /nix/store/nlvvq2r68m7jga3g24fq1id5psd7rlxc-CVE-2026-25731.patch
patching file COPYRIGHT
patching file pyproject.toml
Hunk #1 succeeded at 56 with fuzz 1.
Hunk #2 succeeded at 97 (offset -1 lines).
Hunk #3 succeeded at 144 (offset -1 lines).
Hunk #4 succeeded at 262 (offset -1 lines).
Hunk #5 succeeded at 277 (offset -1 lines).
patching file resources/templates/html_export_default.tmpl
patching file resources/templates/html_export_default_index.tmpl
patching file src/calibre/ebooks/conversion/plugins/html_output.py
patching file src/templite/__init__.py
patching file resources/templates/html_export_default.mustache
patching file resources/templates/html_export_default_index.mustache
applying patch /nix/store/myrf47p5l5hmwphi1x61g3555bj8806v-dont_build_unrar_plugin.patch
patching file src/calibre/ebooks/metadata/archive.py
Hunk #1 succeeded at 100 (offset 1 line).
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: glibPreInstallPhase
Running phase: installPhase

*
* Running build
*

Traceback (most recent call last):
  File "/build/calibre-8.16.2/setup.py", line 130, in <module>
    sys.exit(main())
             ~~~~^^
  File "/build/calibre-8.16.2/setup.py", line 115, in main
    command.run_all(opts)
    ~~~~~~~~~~~~~~~^^^^^^
  File "/build/calibre-8.16.2/setup/__init__.py", line 250, in run_all
    self.run_cmd(self, opts)
    ~~~~~~~~~~~~^^^^^^^^^^^^
  File "/build/calibre-8.16.2/setup/__init__.py", line 240, in run_cmd
    self.run_cmd(scmd, opts)
    ~~~~~~~~~~~~^^^^^^^^^^^^
  File "/build/calibre-8.16.2/setup/__init__.py", line 244, in run_cmd
    cmd.run(opts)
    ~~~~~~~^^^^^^
  File "/build/calibre-8.16.2/setup/build.py", line 437, in run
    self.env = init_env(debug=opts.debug)
               ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/build/calibre-8.16.2/setup/build.py", line 244, in init_env
    from setup.build_environment import NMAKE, win_cc, win_inc, win_ld, win_lib
  File "/build/calibre-8.16.2/setup/build_environment.py", line 122, in <module>
    qt = {x:readvar(y) for x, y in {'libs':'QT_INSTALL_LIBS', 'plugins':'QT_INSTALL_PLUGINS', 'version_str': 'QT_VERSION'}.items()}
            ~~~~~~~^^^
  File "/build/calibre-8.16.2/setup/build_environment.py", line 118, in readvar
    qraw = subprocess.check_output([QMAKE, '-query']).decode('utf-8')
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py", line 554, in run
    with Popen(*popenargs, **kwargs) as process:
         ~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py", line 1039, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py", line 1876, in _execute_child
    self._posix_spawn(args, executable, env, restore_signals, close_fds,
    ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                      p2cread, p2cwrite,
                      ^^^^^^^^^^^^^^^^^^
                      c2pread, c2pwrite,
                      ^^^^^^^^^^^^^^^^^^
                      errread, errwrite)
                      ^^^^^^^^^^^^^^^^^^
  File "/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py", line 1820, in _posix_spawn
    self.pid = os.posix_spawn(executable, args, env, **kwargs)
               ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/xkw1b8zpzlrzlbgln2ck3aaa3l0zqcg1-qtbase6-setup-hook/bin/qmake'
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.2, NixOS, 26.05 (Yarara), 26.05.20260217.0182a36`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/dx2qikyb4dyb6hbdfywbmsyla0z5a1h3-source`

### Notify maintainers

@pSub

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493843
