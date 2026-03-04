From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bagels: 0.3.9 -> 0.3.12
Date: Wed, 04 Mar 2026 00:11:35 +0000
Message-ID: <493154.c3994355261@nixpkgs.nixlore.dev>
In-Reply-To: <493154@nixpkgs.nixlore.dev>
References: <493154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493154#issuecomment-3994355261
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting an error while starting bagels from your branch! Used the following command:
```nix
nix-build -E '{ remote }:
  let
    parts = builtins.split ":" remote;
    owner = builtins.elemAt parts 0;
    branch = builtins.elemAt parts 2;
    pkgs = import (fetchTarball {
      url = "https://github.com/${owner}/nixpkgs/archive/${branch}.tar.gz";
    }) {};
  in with pkgs; bagels' --argstr remote "tiferrei:bagels"
```
  Python traceback (long)
```
Traceback (most recent call last):
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 143, in __init__
    self._dbapi_connection = engine.raw_connection()
                             ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 3309, in raw_connection
    return self.pool.connect()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 447, in connect
    return _ConnectionFairy._checkout(self)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 1264, in _checkout
    fairy = _ConnectionRecord.checkout(pool)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 711, in checkout
    rec = pool._do_get()
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/impl.py", line 177, in _do_get
    with util.safe_reraise():
         ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/util/langhelpers.py", line 224, in __exit__
    raise exc_value.with_traceback(exc_tb)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/impl.py", line 175, in _do_get
    return self._create_connection()
           ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 388, in _create_connection
    return _ConnectionRecord(self)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 673, in __init__
    self.__connect()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 899, in __connect
    with util.safe_reraise():
         ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/util/langhelpers.py", line 224, in __exit__
    raise exc_value.with_traceback(exc_tb)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 895, in __connect
    self.dbapi_connection = connection = pool._invoke_creator(self)
                                         ~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/create.py", line 661, in connect
    return dialect.connect(*cargs, **cparams)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/default.py", line 630, in connect
    return self.loaded_dbapi.connect(*cargs, **cparams)  # type: ignore[no-any-return]  # NOQA: E501
           ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
sqlite3.OperationalError: unable to open database file

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/5x2919ch2b9xijlwsn3m0v3djpa7pkr4-bagels-0.3.12/lib/python3.13/site-packages/bagels/models/database/app.py", line 91, in _sync_database_schema
    inspector = inspect(db_engine)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/inspection.py", line 140, in inspect
    ret = reg(subject)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/reflection.py", line 313, in _engine_insp
    return Inspector._construct(Inspector._init_engine, bind)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/reflection.py", line 246, in _construct
    init(self, bind)
    ~~~~^^^^^^^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/reflection.py", line 257, in _init_engine
    engine.connect().close()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 3285, in connect
    return self._connection_cls(self)
           ~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 145, in __init__
    Connection._handle_dbapi_exception_noconnection(
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
        err, dialect, engine
        ^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 2448, in _handle_dbapi_exception_noconnection
    raise sqlalchemy_exception.with_traceback(exc_info[2]) from e
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 143, in __init__
    self._dbapi_connection = engine.raw_connection()
                             ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/base.py", line 3309, in raw_connection
    return self.pool.connect()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 447, in connect
    return _ConnectionFairy._checkout(self)
           ~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 1264, in _checkout
    fairy = _ConnectionRecord.checkout(pool)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 711, in checkout
    rec = pool._do_get()
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/impl.py", line 177, in _do_get
    with util.safe_reraise():
         ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/util/langhelpers.py", line 224, in __exit__
    raise exc_value.with_traceback(exc_tb)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/impl.py", line 175, in _do_get
    return self._create_connection()
           ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 388, in _create_connection
    return _ConnectionRecord(self)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 673, in __init__
    self.__connect()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 899, in __connect
    with util.safe_reraise():
         ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/util/langhelpers.py", line 224, in __exit__
    raise exc_value.with_traceback(exc_tb)
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/pool/base.py", line 895, in __connect
    self.dbapi_connection = connection = pool._invoke_creator(self)
                                         ~~~~~~~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/create.py", line 661, in connect
    return dialect.connect(*cargs, **cparams)
           ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File "/nix/store/d7a4galr89nix9z2a24lkrla8jb5x6dl-python3.13-sqlalchemy-2.0.45/lib/python3.13/site-packages/sqlalchemy/engine/default.py", line 630, in connect
    return self.loaded_dbapi.connect(*cargs, **cparams)  # type: ignore[no-any-return]  # NOQA: E501
           ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
sqlalchemy.exc.OperationalError: (sqlite3.OperationalError) unable to open database file
(Background on this error at: https://sqlalche.me/e/20/e3q8)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/5x2919ch2b9xijlwsn3m0v3djpa7pkr4-bagels-0.3.12/bin/.bagels-wrapped", line 9, in <module>
    sys.exit(cli())
             ~~~^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1485, in __call__
    return self.main(*args, **kwargs)
           ~~~~~~~~~^^^^^^^^^^^^^^^^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1406, in main
    rv = self.invoke(ctx)
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1851, in invoke
    rv = super().invoke(ctx)
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 1269, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/core.py", line 824, in invoke
    return callback(*args, **kwargs)
  File "/nix/store/bzj72mzd7wb18f03qfk54i1n01gz966z-python3.13-click-8.3.1/lib/python3.13/site-packages/click/decorators.py", line 34, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/5x2919ch2b9xijlwsn3m0v3djpa7pkr4-bagels-0.3.12/lib/python3.13/site-packages/bagels/__main__.py", line 104, in cli
    init_db()
    ~~~~~~~^^
  File "/nix/store/5x2919ch2b9xijlwsn3m0v3djpa7pkr4-bagels-0.3.12/lib/python3.13/site-packages/bagels/models/database/app.py", line 119, in init_db
    _sync_database_schema()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/5x2919ch2b9xijlwsn3m0v3djpa7pkr4-bagels-0.3.12/lib/python3.13/site-packages/bagels/models/database/app.py", line 115, in _sync_database_schema
    raise Exception(f"Failed to sync database schema: {str(e)}")
Exception: Failed to sync database schema: (sqlite3.OperationalError) unable to open database file
(Background on this error at: https://sqlalche.me/e/20/e3q8)
```
