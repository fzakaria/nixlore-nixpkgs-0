From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaleido: remove sbcl dependency (!!!)
Date: Fri, 24 Oct 2025 20:50:53 +0000
Message-ID: <454818.r3378801800@nixpkgs.nixlore.dev>
In-Reply-To: <454818@nixpkgs.nixlore.dev>
References: <454818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454818#pullrequestreview-3378801800
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Using the test figure export (`python3Packages.kaleido.passthru.tests.kaleido`)

Before:

https://github.com/user-attachments/assets/1a9eb188-96ff-4dac-b641-7e5b3fa53c95

After:

`plotly` does not compile; many test fails, e.g.
```
    def _posix_spawn(self, args, executable, env, restore_signals, close_fds,
                     p2cread, p2cwrite,
                     c2pread, c2pwrite,
                     errread, errwrite):
        """Execute program using os.posix_spawn()."""
        kwargs = {}
        if restore_signals:
            # See _Py_RestoreSignals() in Python/pylifecycle.c
            sigset = []
            for signame in ('SIGPIPE', 'SIGXFZ', 'SIGXFSZ'):
                signum = getattr(signal, signame, None)
                if signum is not None:
                    sigset.append(signum)
            kwargs['setsigdef'] = sigset

        file_actions = []
        for fd in (p2cwrite, c2pread, errread):
            if fd != -1:
                file_actions.append((os.POSIX_SPAWN_CLOSE, fd))
        for fd, fd2 in (
            (p2cread, 0),
            (c2pwrite, 1),
            (errwrite, 2),
        ):
            if fd != -1:
                file_actions.append((os.POSIX_SPAWN_DUP2, fd, fd2))

        if close_fds:
            file_actions.append((os.POSIX_SPAWN_CLOSEFROM, 3))

        if file_actions:
            kwargs['file_actions'] = file_actions

>       self.pid = os.posix_spawn(executable, args, env, **kwargs)
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
E       FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqfll2vby01m6scallhhn5xmy7zd-python3.13-kaleido-0.2.1/lib/python3.13/site-packages/kaleido/executable/kaleido'

/nix/store/cfapjd2rvqrpry4grb0kljnp8bvnvfxz-python3-3.13.8/lib/python3.13/subprocess.py:1801: FileNotFoundError
```
```
=========================== short test summary info ============================
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image_returns_bytes - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_fulljson - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_write_image - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_to_image_kwargs - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_kaleido_engine_write_image_kwargs - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_image_renderer - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
FAILED tests/test_optional/test_kaleido/test_kaleido.py::test_bytesio - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/y340wqf...
= 8 failed, 3090 passed, 21 skipped, 191 deselected, 4 xfailed, 696 warnings in 128.27s (0:02:08) =
```
I can't remember exactly why I added all the dependencies that I did, but you've removed at least one that was needed for `kaleido` to install itself correctly.

---

~~Also, I discovered kaleido's `passthru.tests.kaleido` is missing itself as a dependency. I'll fix that in a seperate PR, or you could add `kaleido` to the `nativeBuildInputs` in this PR which I would accept.~~ Opened https://github.com/NixOS/nixpkgs/pull/455365
