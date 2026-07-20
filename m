From: "kacper-uminski" <kacper-uminski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codechecker: Split base components out into unwrapped package
Date: Mon, 20 Jul 2026 12:58:24 +0000
Message-ID: <541962.c5022494280@nixpkgs.nixlore.dev>
In-Reply-To: <541962@nixpkgs.nixlore.dev>
References: <541962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541962#issuecomment-5022494280
X-GitHub-Login: kacper-uminski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felixsinger  I get the same crash here as 6.28.2, for some reason.
```
❯ nix run github:felixsinger/nixpkgs?ref=pkgs/codechecker/wrapper#codechecker server
/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/api/authentication.py:14: AuthlibDeprecationWarning: authlib.jose module is deprecated, please use joserfc instead.
It will be compatible before version 2.0.0.
  from authlib.jose import JsonWebToken
[INFO 2026-07-20 14:52:33] - Workspace directory: /home/eumikac/.codechecker
[INFO 2026-07-20 14:52:33] - Config directory: /home/eumikac/.codechecker
[INFO 2026-07-20 14:52:33] - Checking configuration database ...
[INFO 2026-07-20 14:52:34] - Database is up to date.
[INFO 2026-07-20 14:52:34] - Connecting to product databases ...
[INFO 2026-07-20 14:52:34] - Status of products:
-------------------------------------------------------------------------------------------------------------------------------------------------------
Product endpoint | Database status         | Database location                         | Schema version in the database | Schema version in the package
-------------------------------------------------------------------------------------------------------------------------------------------------------
Default          | Database is up to date. | /home/eumikac/.codechecker/Default.sqlite | 24c9660f82b1 (up to date)      | 24c9660f82b1
-------------------------------------------------------------------------------------------------------------------------------------------------------
[WARNING 2026-07-20 14:52:34] - Number of worker processes can not be negative! Default value will be used: 96
[WARNING 2026-07-20 14:52:34] - Number of task worker processes can not be negative! Default value will be used: 96
[INFO 2026-07-20 14:52:34] - Performing database cleanup using 1 concurrent jobs...
/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/api/authentication.py:14: AuthlibDeprecationWarning: authlib.jose module is deprecated, please use joserfc instead.
It will be compatible before version 2.0.0.
  from authlib.jose import JsonWebToken
[INFO 2026-07-20 14:52:34] - Searching for SSL key at /home/eumikac/.codechecker/key.pem, cert at /home/eumikac/.codechecker/cert.pem, not found!
[INFO 2026-07-20 14:52:34] - Falling back to simple, insecure HTTP.
[INFO 2026-07-20 14:52:34] - Using 96 API request handler processes ...
Traceback (most recent call last):
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_common/cli.py", line 259, in main
    sys.exit(args.func(args))
             ~~~~~~~~~^^^^^^
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/cli/server.py", line 420, in __handle
    return main(args)
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/cli/server.py", line 1109, in main
    return server_init_start(args)
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/cli/server.py", line 1056, in server_init_start
    return server.start_server(args.config_directory,
           ~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
                               args.workspace,
                               ^^^^^^^^^^^^^^^
    ...<9 lines>...
                               args.api_handler_processes,
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
                               args.task_worker_processes)
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/server.py", line 1205, in start_server
    spawn_api_process()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/server.py", line 1195, in spawn_api_process
    p = _start_process_with_no_signal_handling(
        target=http_server.serve_forever_with_shutdown_handler,
        name=f"CodeChecker-API-{spawned_api_proc_count}")
  File "/nix/store/gv8gmslkndh11g1vvk2b3ryy5x4clif0-codechecker-unwrapped-6.28.0/lib/python3.14/site-packages/codechecker_server/server.py", line 1177, in _start_process_with_no_signal_handling
    p.start()
    ~~~~~~~^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/process.py", line 121, in start
    self._popen = self._Popen(self)
                  ~~~~~~~~~~~^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/context.py", line 230, in _Popen
    return _default_context.get_context().Process._Popen(process_obj)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/context.py", line 306, in _Popen
    return Popen(process_obj)
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/popen_forkserver.py", line 35, in __init__
    super().__init__(process_obj)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/popen_fork.py", line 20, in __init__
    self._launch(process_obj)
    ~~~~~~~~~~~~^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/popen_forkserver.py", line 47, in _launch
    reduction.dump(process_obj, buf)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/multiprocessing/reduction.py", line 60, in dump
    ForkingPickler(file, protocol).dump(obj)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
_pickle.PicklingError: Can't pickle local object <function create_engine.<locals>.connect at 0x7f3671539fe0>
when serializing dict item '_creator_arg'
when serializing sqlalchemy.pool.impl.NullPool state
when serializing sqlalchemy.pool.impl.NullPool object
when serializing dict item 'pool'
when serializing sqlalchemy.engine.base.Engine state
when serializing sqlalchemy.engine.base.Engine object
when serializing dict item 'bind'
when serializing dict item 'kw'
when serializing sqlalchemy.orm.session.sessionmaker state
when serializing sqlalchemy.orm.session.sessionmaker object
when serializing dict item '_SessionManager__database_connection'
when serializing codechecker_server.session_manager.SessionManager state
when serializing codechecker_server.session_manager.SessionManager object
when serializing dict item 'manager'
when serializing codechecker_server.server.CCSimpleHttpServer state
when serializing codechecker_server.server.CCSimpleHttpServer object
when serializing tuple item 0
when serializing method reconstructor arguments
when serializing method object
when serializing dict item '_target'
when serializing multiprocessing.context.Process state
when serializing multiprocessing.context.Process object
```
