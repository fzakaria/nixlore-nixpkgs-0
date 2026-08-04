From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] goose-cli: 1.28.0 -> 1.47.0; goose-desktop: init at 1.47.0
Date: Tue, 04 Aug 2026 11:42:27 +0000
Message-ID: <511735.c5178509935@nixpkgs.nixlore.dev>
In-Reply-To: <511735@nixpkgs.nixlore.dev>
References: <511735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511735#issuecomment-5178509935
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it's currently failing to build:
```log
goose-cli> multiprocessing.pool.RemoteTraceback:
goose-cli> """
goose-cli> Traceback (most recent call last):
goose-cli>   File "/nix/store/rfh8283cg3amd71cmhq2ypr98p7036k7-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 125, in worker
goose-cli>     result = (True, func(*args, **kwds))
goose-cli>                     ~~~~^^^^^^^^^^^^^^^
goose-cli>   File "/nix/store/rfh8283cg3amd71cmhq2ypr98p7036k7-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 51, in starmapstar
goose-cli>     return list(itertools.starmap(args[0], args[1]))
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 87, in download_tarball
goose-cli>     calculated_checksum = download_file_with_checksum(session, url, tarball_out_dir)
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 53, in download_file_with_checksum
goose-cli>     raise Exception(f"Failed to fetch file from {url}. Status code: {response.status_code}")
goose-cli> Exception: Failed to fetch file from https://crates.io/api/v1/crates/deadpool-runtime/0.1.4/download. Status code: 403
goose-cli> """
goose-cli>
goose-cli> The above exception was the direct cause of the following exception:
goose-cli>
goose-cli> Traceback (most recent call last):
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 414, in <module>
goose-cli>     main()
goose-cli>     ~~~~^^
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 410, in main
goose-cli>     subcommand_func()
goose-cli>     ~~~~~~~~~~~~~~~^^
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 401, in <lambda>
goose-cli>     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
goose-cli>                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
goose-cli>   File "/nix/store/rpickx0wnl28rz29529irv9s97w7fdk6-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 168, in create_vendor_staging
goose-cli>     pool.starmap(download_tarball, tarball_args_gen)
goose-cli>     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
goose-cli>   File "/nix/store/rfh8283cg3amd71cmhq2ypr98p7036k7-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 375, in starmap
goose-cli>     return self._map_async(func, iterable, starmapstar, chunksize).get()
goose-cli>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
goose-cli>   File "/nix/store/rfh8283cg3amd71cmhq2ypr98p7036k7-python3-3.13.12-env/lib/python3.13/multiprocessing/pool.py", line 774, in get
goose-cli>     raise self._value
goose-cli> Exception: Failed to fetch file from https://crates.io/api/v1/crates/deadpool-runtime/0.1.4/download. Status code: 403
```
