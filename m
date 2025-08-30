From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargoVendor: add requests socks support
Date: Sat, 30 Aug 2025 07:16:26 +0000
Message-ID: <438535.c3239023054@nixpkgs.nixlore.dev>
In-Reply-To: <438535@nixpkgs.nixlore.dev>
References: <438535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438535#issuecomment-3239023054
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crash log:
```
multiprocessing.pool.RemoteTraceback: 
"""
Traceback (most recent call last):
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 125, in worker
    result = (True, func(*args, **kwds))
                    ~~~~^^^^^^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 51, in starmapstar
    return list(itertools.starmap(args[0], args[1]))
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 86, in download_tarball
    calculated_checksum = download_file_with_checksum(session, url, tarball_out_dir)
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 50, in download_file_with_checksum
    with session.get(url, stream=True) as response:
         ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/sessions.py", line 602, in get
    return self.request("GET", url, **kwargs)
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/sessions.py", line 589, in request
    resp = self.send(prep, **send_kwargs)
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/sessions.py", line 703, in send
    r = adapter.send(request, **kwargs)
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/adapters.py", line 649, in send
    conn = self.get_connection_with_tls_context(
        request, verify, proxies=proxies, cert=cert
    )
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/adapters.py", line 499, in get_connection_with_tls_context
    proxy_manager = self.proxy_manager_for(proxy)
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/adapters.py", line 300, in proxy_manager_for
    manager = self.proxy_manager[proxy] = SOCKSProxyManager(
                                          ~~~~~~~~~~~~~~~~~^
        proxy,
        ^^^^^^
    ...<5 lines>...
        **proxy_kwargs,
        ^^^^^^^^^^^^^^^
    )
    ^
  File "/nix/store/f3awripqqwbv8hhxc07g8gx7i609qxh8-python3-3.13.6-env/lib/python3.13/site-packages/requests/adapters.py", line 64, in SOCKSProxyManager
    raise InvalidSchema("Missing dependencies for SOCKS support.")
requests.exceptions.InvalidSchema: Missing dependencies for SOCKS support.
"""

The above exception was the direct cause of the following exception:

Traceback (most recent call last):
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
    main()
    ~~~~^^
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
    subcommand_func()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 336, in <lambda>
    "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
                                     ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 167, in create_vendor_staging
    pool.starmap(download_tarball, tarball_args_gen)
    ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 375, in starmap
    return self._map_async(func, iterable, starmapstar, chunksize).get()
           ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 774, in get
    raise self._value
requests.exceptions.InvalidSchema: Missing dependencies for SOCKS support.
error: Cannot build '/nix/store/g2j5l6lzx9ly1asj652gn3vqljxw4jxq-turnon-2.7.4-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/bjs99njlcx3z0a46j57ikic173vb58xc-turnon-2.7.4-vendor-staging
       Last 25 log lines:
       >     raise InvalidSchema("Missing dependencies for SOCKS support.")
       > requests.exceptions.InvalidSchema: Missing dependencies for SOCKS support.
       > """
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 336, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wm21zf8lf76m5n3smvhi87igz78j5y6l-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 167, in create_vendor_staging
       >     pool.starmap(download_tarball, tarball_args_gen)
       >     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 375, in starmap
       >     return self._map_async(func, iterable, starmapstar, chunksize).get()
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/multiprocessing/pool.py", line 774, in get
       >     raise self._value
       > requests.exceptions.InvalidSchema: Missing dependencies for SOCKS support.
       For full logs, run:
         nix log /nix/store/g2j5l6lzx9ly1asj652gn3vqljxw4jxq-turnon-2.7.4-vendor-staging.drv
error: Cannot build '/nix/store/gnc28fcsrkkpbh71w80rc9a6m1nvckl8-turnon-2.7.4-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/9jq25nkmz0q2822yl83pgk3wxzc01w6w-turnon-2.7.4-vendor
error: Cannot build '/nix/store/xfxcd45dba16w4mzhmxramxblwzffxf8-turnon-2.7.4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/3lifnqyraskqifrsmyc0yy5zba6wd8gr-turnon-2.7.4
```
