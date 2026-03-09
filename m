From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: calibre (march)
Date: Mon, 09 Mar 2026 19:25:45 +0000
Message-ID: <452283.c4026190453@nixpkgs.nixlore.dev>
In-Reply-To: <452283@nixpkgs.nixlore.dev>
References: <452283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452283#issuecomment-4026190453
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Calibre fails to build on nixos-unstable, with a Qt related error:
```
Using udevCheckHook
Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/rd46j9g4jy0jllc9brdljp7ws1qrkp37-calibre-8.16.2.tar.xz
source root is calibre-8.16.2
setting SOURCE_DATE_EPOCH to timestamp 1764993169 of file "calibre-8.16.2/update-on-ox"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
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
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: glibPreInstallPhase
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }

*
* Running build
*

Traceback (most recent call last):
  File [35m"/build/calibre-8.16.2/setup.py"[0m, line [35m130[0m, in [35m<module>[0m
    sys.exit([31mmain[0m[1;31m()[0m)
             [31m~~~~[0m[1;31m^^[0m
  File [35m"/build/calibre-8.16.2/setup.py"[0m, line [35m115[0m, in [35mmain[0m
    [31mcommand.run_all[0m[1;31m(opts)[0m
    [31m~~~~~~~~~~~~~~~[0m[1;31m^^^^^^[0m
  File [35m"/build/calibre-8.16.2/setup/__init__.py"[0m, line [35m250[0m, in [35mrun_all[0m
    [31mself.run_cmd[0m[1;31m(self, opts)[0m
    [31m~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^[0m
  File [35m"/build/calibre-8.16.2/setup/__init__.py"[0m, line [35m240[0m, in [35mrun_cmd[0m
    [31mself.run_cmd[0m[1;31m(scmd, opts)[0m
    [31m~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^[0m
  File [35m"/build/calibre-8.16.2/setup/__init__.py"[0m, line [35m244[0m, in [35mrun_cmd[0m
    [31mcmd.run[0m[1;31m(opts)[0m
    [31m~~~~~~~[0m[1;31m^^^^^^[0m
  File [35m"/build/calibre-8.16.2/setup/build.py"[0m, line [35m437[0m, in [35mrun[0m
    self.env = [31minit_env[0m[1;31m(debug=opts.debug)[0m
               [31m~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^[0m
  File [35m"/build/calibre-8.16.2/setup/build.py"[0m, line [35m244[0m, in [35minit_env[0m
    from setup.build_environment import NMAKE, win_cc, win_inc, win_ld, win_lib
  File [35m"/build/calibre-8.16.2/setup/build_environment.py"[0m, line [35m122[0m, in [35m<module>[0m
    qt = {x:[31mreadvar[0m[1;31m(y)[0m for x, y in {'libs':'QT_INSTALL_LIBS', 'plugins':'QT_INSTALL_PLUGINS', 'version_str': 'QT_VERSION'}.items()}
            [31m~~~~~~~[0m[1;31m^^^[0m
  File [35m"/build/calibre-8.16.2/setup/build_environment.py"[0m, line [35m118[0m, in [35mreadvar[0m
    qraw = [31msubprocess.check_output[0m[1;31m([QMAKE, '-query'])[0m.decode('utf-8')
           [31m~~~~~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py"[0m, line [35m472[0m, in [35mcheck_output[0m
    return [31mrun[0m[1;31m(*popenargs, stdout=PIPE, timeout=timeout, check=True,[0m
           [31m~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
               [1;31m**kwargs)[0m.stdout
               [1;31m^^^^^^^^^[0m
  File [35m"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py"[0m, line [35m554[0m, in [35mrun[0m
    with [31mPopen[0m[1;31m(*popenargs, **kwargs)[0m as process:
         [31m~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py"[0m, line [35m1039[0m, in [35m__init__[0m
    [31mself._execute_child[0m[1;31m(args, executable, preexec_fn, close_fds,[0m
    [31m~~~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
                        [1;31mpass_fds, cwd, env,[0m
                        [1;31m^^^^^^^^^^^^^^^^^^^[0m
    ...<5 lines>...
                        [1;31mgid, gids, uid, umask,[0m
                        [1;31m^^^^^^^^^^^^^^^^^^^^^^[0m
                        [1;31mstart_new_session, process_group)[0m
                        [1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py"[0m, line [35m1876[0m, in [35m_execute_child[0m
    [31mself._posix_spawn[0m[1;31m(args, executable, env, restore_signals, close_fds,[0m
    [31m~~~~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
                      [1;31mp2cread, p2cwrite,[0m
                      [1;31m^^^^^^^^^^^^^^^^^^[0m
                      [1;31mc2pread, c2pwrite,[0m
                      [1;31m^^^^^^^^^^^^^^^^^^[0m
                      [1;31merrread, errwrite)[0m
                      [1;31m^^^^^^^^^^^^^^^^^^[0m
  File [35m"/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/subprocess.py"[0m, line [35m1820[0m, in [35m_posix_spawn[0m
    self.pid = [31mos.posix_spawn[0m[1;31m(executable, args, env, **kwargs)[0m
               [31m~~~~~~~~~~~~~~[0m[1;31m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[1;35mFileNotFoundError[0m: [35m[Errno 2] No such file or directory: '/nix/store/xkw1b8zpzlrzlbgln2ck3aaa3l0zqcg1-qtbase6-setup-hook/bin/qmake'[0m
```I temporarily solved this by running Calibre via an older version of nixpkgs (`nix run nixpkgs/nixos-24.05#calibre`), but this issue is here from at least one month on my side.
