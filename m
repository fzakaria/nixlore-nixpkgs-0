From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] szurubooru: 2.5-unstable-2025-02-11 -> 2.5-unstable-2025-07-19, fix build for python3.13
Date: Fri, 15 Aug 2025 22:01:06 +0000
Message-ID: <427826.c3192861680@nixpkgs.nixlore.dev>
In-Reply-To: <427826@nixpkgs.nixlore.dev>
References: <427826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427826#issuecomment-3192861680
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still getting the following here, just as before:
>
> ```
> Aug 05 02:03:24 scorpii szurubooru-start[72812]: Traceback (most recent call last):
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/bin/.alembic-wrapped", line 9, in <module>
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     sys.exit(main())
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:              ^^^^^^
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/config.py", line 636, in main
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     CommandLine(prog=prog).main(argv=argv)
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/config.py", line 626, in main
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     self.run_cmd(cfg, options)
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/config.py", line 603, in run_cmd
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     fn(
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/command.py", line 408, in upgrade
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     script.run_env()
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/script/base.py", line 586, in run_env
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     util.load_python_file(self.dir, "env.py")
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/util/pyfiles.py", line 95, in load_python_file
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     module = load_module_py(module_id, path)
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/44f3l0ylsqzlvb1inbq07wv2ynm99x2l-python3.12-alembic-1.15.2/lib/python3.12/site-packages/alembic/util/pyfiles.py", line 113, in load_module_py
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     spec.loader.exec_module(module)  # type: ignore
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "<frozen importlib._bootstrap_external>", line 999, in exec_module
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/h5fp4igl72mbgw7fqwzh29pgyf11ipsn-source/server/szurubooru/migrations/env.py", line 22, in <module>
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     import szurubooru.config  # noqa: E402
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     ^^^^^^^^^^^^^^^^^^^^^^^^
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:   File "/nix/store/h5fp4igl72mbgw7fqwzh29pgyf11ipsn-source/server/szurubooru/migrations/../../szurubooru/config.py", line 5, in <module>
> Aug 05 02:03:24 scorpii szurubooru-start[72812]:     import yaml
> Aug 05 02:03:24 scorpii szurubooru-start[72812]: ModuleNotFoundError: No module named 'yaml'
> ```
>
> Do you know anything about that and/or is this supposed to cover it? Thanks

Hello, sorry for the late reply, I've checked and the tests succeed but it doesn't work when I'm starting it in a VM. I'll try to figure it out
