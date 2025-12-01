From: "EclStas" <EclStas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chipsec: disable autologs by default
Date: Mon, 01 Dec 2025 17:29:11 +0000
Message-ID: <466799.c3597893526@nixpkgs.nixlore.dev>
In-Reply-To: <466799@nixpkgs.nixlore.dev>
References: <466799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466799#issuecomment-3597893526
X-GitHub-Login: EclStas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not changing the log path makes it so chipsec will fail to run.
```shell
$ nix run .#chipsec

Traceback (most recent call last):
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/bin/.chipsec_main-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec_main.py", line 466, in main
    chipsecMain = ChipsecMain(par, argv)
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec_main.py", line 132, in __init__
    self.parse_switches()
    ~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec_main.py", line 373, in parse_switches
    self.logger.set_autolog_file("main")
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec/library/logger.py", line 223, in set_autolog_file
    if self.create_logs_folder():
       ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec/library/logger.py", line 216, in create_logs_folder
    os.mkdir(self.LOG_PATH)
    ~~~~~~~~^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/nix/store/c63188p7h5ab1s77pxh98p3yl8vnd1id-chipsec-1.13.17/lib/python3.13/site-packages/chipsec/library/../../logs'
```
It is possible to pass the `-nl` flag to disable the log, in which case it runs fine.

Given that `chipsec` is very much a research tool (there is a big warning when loading the kernel driver to not use it in production systems), I don't know how concerned I am about the potential information leak.
