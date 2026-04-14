From: "30350n" <30350n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/inventree: add module services and test
Date: Tue, 14 Apr 2026 09:21:44 +0000
Message-ID: <508844.rc3078413375@nixpkgs.nixlore.dev>
In-Reply-To: <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
References: <508844@nixpkgs.nixlore.dev> <508844.patch.c150445adf28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508844#discussion_r3078413375
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/inventree.nix b/nixos/modules/services/misc/inventree.nix
> @@ -0,0 +1,447 @@
> [...]
> +          INVENTREE_DB_NAME = cfg.database.dbname;
> +          INVENTREE_DB_HOST = cfg.database.dbhost;
> +          INVENTREE_DB_USER = cfg.database.dbuser;
> +          INVENTREE_DB_PORT = toString cfg.database.dbport;
> +
> +          INVENTREE_CONFIG_FILE = lib.mkDefault "${cfg.dataDir}/config/config.yaml";
> +          INVENTREE_OIDC_PRIVATE_KEY_FILE = lib.mkDefault "${cfg.dataDir}/config/oidc_private_key.txt";
> +          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.package}/lib/inventree/static";

```suggestion
          INVENTREE_STATIC_ROOT = lib.mkDefault "${cfg.dataDir}/data/static_root";
```
Fixes `Permission denied` error caused by `whitenoise` trying to write to nix store directory.

Full Traceback
Traceback (most recent call last):
  File "/nix/store/wv84gbraxw1l8nnipv2ksdx0zripi85w-inventree-1.2.6/lib/inventree/src/backend/InvenTree/manage.py", line 25, in <module>
    main()
    ~~~~^^
  File "/nix/store/wv84gbraxw1l8nnipv2ksdx0zripi85w-inventree-1.2.6/lib/inventree/src/backend/InvenTree/manage.py", line 21, in main
    execute_from_command_line(sys.argv)
    ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/core/management/__init__.py", line 442, in>
    utility.execute()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/core/management/__init__.py", line 436, in>
    self.fetch_command(subcommand).run_from_argv(self.argv)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/core/management/base.py", line 420, in run>
    self.execute(*args, **cmd_options)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/core/management/base.py", line 464, in exe>
    output = self.handle(*args, **options)
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/contrib/staticfiles/management/commands/co>
    collected = self.collect()
  File "/nix/store/2w61f6xalzhxmrqjspysfyfsj32jpcbq-python3.13-django-5.2.12/lib/python3.13/site-packages/django/contrib/staticfiles/management/commands/co>
    for original_path, processed_path, processed in processor:
                                                    ^^^^^^^^^
  File "/nix/store/645dca8h112pzx9vqkkc5nxhfdd4y912-python3.13-whitenoise-6.11.0/lib/python3.13/site-packages/whitenoise/storage.py", line 52, in post_proc>
    yield from future.result()
               ~~~~~~~~~~~~~^^
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/concurrent/futures/_base.py", line 449, in result
    return self.__get_result()
           ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/concurrent/futures/_base.py", line 401, in __get_result
    raise self._exception
  File "/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/concurrent/futures/thread.py", line 59, in run
    result = self.fn(*self.args, **self.kwargs)
  File "/nix/store/645dca8h112pzx9vqkkc5nxhfdd4y912-python3.13-whitenoise-6.11.0/lib/python3.13/site-packages/whitenoise/storage.py", line 40, in _compress>
    for compressed_path in self.compressor.compress(full_path):
                           ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^
  File "/nix/store/645dca8h112pzx9vqkkc5nxhfdd4y912-python3.13-whitenoise-6.11.0/lib/python3.13/site-packages/whitenoise/compress.py", line 90, in compress
    filenames.append(self.write_data(path, compressed, ".br", stat_result))
                     ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/645dca8h112pzx9vqkkc5nxhfdd4y912-python3.13-whitenoise-6.11.0/lib/python3.13/site-packages/whitenoise/compress.py", line 132, in write_d>
    with open(filename, "wb") as f:
         ~~~~^^^^^^^^^^^^^^^^
PermissionError: [Errno 13] Permission denied: '/nix/store/wv84gbraxw1l8nnipv2ksdx0zripi85w-inventree-1.2.6/lib/inventree/static/admin/css/nav_sidebar.css.>
