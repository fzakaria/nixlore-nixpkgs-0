From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Fri, 30 Oct 2026 12:59:25 +0000
Message-ID: <552387.c6523419250@nixpkgs.nixlore.dev>
In-Reply-To: <552387@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#issuecomment-6523419250
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the current bambuddy version in unstable I get the following error:
```
bambuddy                                                                                                                                                                                                                                        13:57:36
Traceback (most recent call last):
  File "/nix/store/i2piv8d36lq19wz9mfzj7qpbkj8zvzd0-python3.14-uvicorn-0.51.0/bin/.uvicorn-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/click/core.py", line 1514, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/click/core.py", line 1435, in main
    rv = self.invoke(ctx)
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/click/core.py", line 1298, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/click/core.py", line 853, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/uvicorn/main.py", line 440, in main
    run(
    ~~~^
        app,
        ^^^^
    ...<48 lines>...
        reset_contextvars=reset_contextvars,
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/uvicorn/main.py", line 609, in run
    config.load_app()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/uvicorn/config.py", line 427, in load_app
    return import_from_string(self.app)
  File "/nix/store/va2na798xgm2cpi2yyniagp7n4390lg6-python3-3.14.7-env/lib/python3.14/site-packages/uvicorn/importer.py", line 19, in import_from_string
    module = importlib.import_module(module_str)
  File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/importlib/__init__.py", line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1406, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1371, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1342, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 938, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 759, in exec_module
  File "<frozen importlib._bootstrap>", line 491, in _call_with_frames_removed
  File "/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/backend/app/main.py", line 20, in <module>
    from backend.app.api.routes import (
    ...<55 lines>...
    )
  File "/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/backend/app/api/routes/ams_history.py", line 10, in <module>
    from backend.app.core.auth import RequirePermissionIfAuthEnabled
  File "/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/backend/app/core/auth.py", line 19, in <module>
    from backend.app.core.database import async_session, get_db
  File "/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/backend/app/core/database.py", line 9, in <module>
    from backend.app.core.config import settings
  File "/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/backend/app/core/config.py", line 153, in <module>
    settings.archive_dir.mkdir(parents=True, exist_ok=True)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/pathlib/__init__.py", line 1011, in mkdir
    os.mkdir(self, mode)
    ~~~~~~~~^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/ivrbkwvqwblv7njg8b3wg4azflfzy7x6-bambuddy-1.2.5.1/lib/bambuddy/archive'
```
Is this fixed by this PR?
