From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python314Packages.rzpipe: `OSError: librz_core.so.0.8: cannot open shared object file: No such file or directory`
Date: Sun, 25 Jan 2026 17:32:28 +0000
Message-ID: <483465.c3796992185@nixpkgs.nixlore.dev>
In-Reply-To: <483465@nixpkgs.nixlore.dev>
References: <483465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483465#issuecomment-3796992185
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bpavuk cannot reproduce (tested on commit https://github.com/NixOS/nixpkgs/commit/f36330bf81e58a7df04a603806c9d01eefc7a4bb):
```bash
$ nix-build -E "(import ./. {}).python314.withPackages (p: with p; [ rzpipe ])" 
```
```bash
$ ./result/bin/python test.py
['test.py']
```
### __

Adding `rz = rzpipe.open(sys.argv[1])` (which was commented in your example) yield a different error:
```
Traceback (most recent call last):
  File "/home/sigmanificient/repos/nixpkgs/result/lib/python3.14/site-packages/rzpipe/open_sync.py", line 60, in __init__
    self.process = Popen(
                   ~~~~~^
        cmd, shell=False, stdin=PIPE, stdout=PIPE, bufsize=0
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/home/sigmanificient/repos/nixpkgs/result/lib/python3.14/subprocess.py", line 1038, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                        pass_fds, cwd, env,
                        ^^^^^^^^^^^^^^^^^^^
    ...<5 lines>...
                        gid, gids, uid, umask,
                        ^^^^^^^^^^^^^^^^^^^^^^
                        start_new_session, process_group)
                        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/home/sigmanificient/repos/nixpkgs/result/lib/python3.14/subprocess.py", line 1989, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'rizin'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/home/sigmanificient/repos/nixpkgs/test.py", line 11, in <module>
    main()
    ~~~~^^
  File "/home/sigmanificient/repos/nixpkgs/test.py", line 7, in main
    rz = rzpipe.open(sys.argv[1])
  File "/home/sigmanificient/repos/nixpkgs/result/lib/python3.14/site-packages/rzpipe/open_sync.py", line 64, in __init__
    raise Exception("ERROR: Cannot find rizin in PATH")
Exception: ERROR: Cannot find rizin in PATH
```
