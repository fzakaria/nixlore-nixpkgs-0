From: "maxammann" <maxammann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: setproctitle
Date: Mon, 12 Jan 2026 11:29:00 +0000
Message-ID: <479313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479313
X-GitHub-Login: maxammann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce
```
nix-shell -p ansible
```
### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/319092152/nixlog/1

### Relevant log output
```console
============================ test session starts ==============================
platform darwin -- Python 3.13.11, pytest-8.4.2, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-35188-823640774/source
configfile: pyproject.toml
collected 28 items / 1 deselected / 27 selected                                

tests/module_test.py ...                                                 [ 11%]
tests/setproctitle_test.py .s.s........ssss.FF                           [ 81%]
tests/setthreadtitle_test.py sss                                         [ 92%]
tests/test_win32.py ss                                                   [100%]

=================================== FAILURES ===================================
______________________________ test_fork_segfault ______________________________

    def test_fork_segfault():
>       run_script(
            """\
    import multiprocessing as mp
    from setproctitle import setproctitle
    
    def foo():
        setproctitle('title in child')
    
    setproctitle('title in parent')
    mp.set_start_method("fork")
    p = mp.Process(target=foo)
    p.start()
    p.join()
    assert p.exitcode == 0, f"p.exitcode is {p.exitcode}"
    """
        )

tests/setproctitle_test.py:477: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

script = 'import multiprocessing as mp\nfrom setproctitle import setproctitle\n\ndef foo():\n    setproctitle(\'title in child\...thod("fork")\np = mp.Process(target=foo)\np.start()\np.join()\nassert p.exitcode == 0, f"p.exitcode is {p.exitcode}"\n'
args = None
executable = '/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/bin/python3.13'
env = None

    def run_script(script=None, args=None, executable=None, env=None):
        """run a script in a separate process.
    
        if the script completes successfully, return its ``stdout``,
        else fail the test.
        """
        if executable is None:
            executable = sys.executable
    
        cmdline = str(executable)
        if args:
            cmdline = cmdline + " " + args
    
        proc = sp.Popen(
            cmdline,
            stdin=sp.PIPE,
            stdout=sp.PIPE,
            stderr=sp.PIPE,
            env=env,
            shell=True,
            close_fds=True,
        )
    
        out, err = proc.communicate(script and script.encode())
        if 0 != proc.returncode:
            if out:
                print(out.decode("utf8", "replace"), file=sys.stdout)
            if err:
                print(err.decode("utf8", "replace"), file=sys.stderr)
>           pytest.fail("test script failed")
E           Failed: test script failed

tests/conftest.py:154: Failed
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "<stdin>", line 12, in <module>
AssertionError: p.exitcode is -11

__________________________ test_thread_fork_segfault ___________________________

    def test_thread_fork_segfault():
>       run_script(
            """\
    import multiprocessing as mp
    from threading import Thread
    from setproctitle import setproctitle
    
    def foo():
        setproctitle("title in child")
    
    def thread():
        global p
        p = mp.Process(target=foo)
        p.start()
        p.join()
    
    p = None
    mp.set_start_method("fork")
    t = Thread(target=thread)
    t.start()
    t.join()
    assert p.exitcode == 0, f"p.exitcode is {p.exitcode}"
    """
        )

tests/setproctitle_test.py:496: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

script = 'import multiprocessing as mp\nfrom threading import Thread\nfrom setproctitle import setproctitle\n\ndef foo():\n    ...ethod("fork")\nt = Thread(target=thread)\nt.start()\nt.join()\nassert p.exitcode == 0, f"p.exitcode is {p.exitcode}"\n'
args = None
executable = '/nix/store/harvwv14nmfr4ci99s7lypjcm1jw2fq8-python3-3.13.11/bin/python3.13'
env = None

    def run_script(script=None, args=None, executable=None, env=None):
        """run a script in a separate process.
    
        if the script completes successfully, return its ``stdout``,
        else fail the test.
        """
        if executable is None:
            executable = sys.executable
    
        cmdline = str(executable)
        if args:
            cmdline = cmdline + " " + args
    
        proc = sp.Popen(
            cmdline,
            stdin=sp.PIPE,
            stdout=sp.PIPE,
            stderr=sp.PIPE,
            env=env,
            shell=True,
            close_fds=True,
        )
    
        out, err = proc.communicate(script and script.encode())
        if 0 != proc.returncode:
            if out:
                print(out.decode("utf8", "replace"), file=sys.stdout)
            if err:
                print(err.decode("utf8", "replace"), file=sys.stderr)
>           pytest.fail("test script failed")
E           Failed: test script failed

tests/conftest.py:154: Failed
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "<stdin>", line 19, in <module>
AssertionError: p.exitcode is -11

=========================== short test summary info ============================
FAILED tests/setproctitle_test.py::test_fork_segfault - Failed: test script failed
FAILED tests/setproctitle_test.py::test_thread_fork_segfault - Failed: test script failed
============ 2 failed, 14 passed, 11 skipped, 1 deselected in 0.58s ============
error: Cannot build '/nix/store/9mwdpknrv74v50yf1g015dwjqjk0vcrl-python3.13-setproctitle-1.3.7.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/5qll6rmikrfw1yl42ml47zwcaqchm3r1-python3.13-setproctitle-1.3.7
         /nix/store/pbsqls479yhdcy563s5p3v0rq32px2hl-python3.13-setproctitle-1.3.7-dist
       Last 25 log lines:
       >             stderr=sp.PIPE,
       >             env=env,
       >             shell=True,
       >             close_fds=True,
       >         )
       >     
       >         out, err = proc.communicate(script and script.encode())
       >         if 0 != proc.returncode:
       >             if out:
       >                 print(out.decode("utf8", "replace"), file=sys.stdout)
       >             if err:
       >                 print(err.decode("utf8", "replace"), file=sys.stderr)
       > >           pytest.fail("test script failed")
       > E           Failed: test script failed
       >
       > tests/conftest.py:154: Failed
       > ----------------------------- Captured stderr call -----------------------------
       > Traceback (most recent call last):
       >   File "<stdin>", line 19, in <module>
       > AssertionError: p.exitcode is -11
       >
       > =========================== short test summary info ============================
       > FAILED tests/setproctitle_test.py::test_fork_segfault - Failed: test script failed
       > FAILED tests/setproctitle_test.py::test_thread_fork_segfault - Failed: test script failed
       > ============ 2 failed, 14 passed, 11 skipped, 1 deselected in 0.58s ============
       For full logs, run:
         nix log /nix/store/9mwdpknrv74v50yf1g015dwjqjk0vcrl-python3.13-setproctitle-1.3.7.drv
error: Cannot build '/nix/store/6kpcjfgxyf1f3d2kvmmc9qkn7licqdga-python3.13-gunicorn-23.0.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/7zdrxcmy68sxnaxpns6cz8x9q3yh28li-python3.13-gunicorn-23.0.0
         /nix/store/n8hiaxvf26pr2012kjibzkm1kznn2g82-python3.13-gunicorn-23.0.0-dist
error: Cannot build '/nix/store/hb6zb5k7anqq89js70gib8fycdh5azy2-python3.13-aiohttp-3.13.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/f21qsqpgcylvv3v1497vylp9dsasrpha-python3.13-aiohttp-3.13.2-dist
         /nix/store/vq99l49673k7c60x2w7sb98vigxbdl3j-python3.13-aiohttp-3.13.2
error: Cannot build '/nix/store/0fvb4xphsm48hw1rjnjcaa2bb845gdrh-python3.13-openai-2.7.2.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/mfwmdbm1ycx3mqxy5a3fm0ijxkhjnzcv-python3.13-openai-2.7.2-dist
         /nix/store/phi5p398k8bqc5ykxg7j71mabgm7vzpv-python3.13-openai-2.7.2
```
### Additional context

Only tests fail.

### System metadata

/nix/store/hhzg7sy1d5p6l0jkjcblqm3n7r9xzbya-apple-sdk-14.4/nix-support/setup-hook: line 82: [: : integer expression expected
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.2.0, macOS 26.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2+1`
 - channels(root): `"darwin-25.11.tar.gz, home-manager-25.11.tar.gz, nixpkgs-25.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/nv55l28rva3j178szc989dv03zw1bh94-nixpkgs-25.11/nixpkgs`

### Notify maintainers

@exi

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479313
