From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: use cargoHash from finalAttrs
Date: Wed, 21 Oct 2026 23:52:53 +0000
Message-ID: <472287.rc4343173063@nixpkgs.nixlore.dev>
In-Reply-To: <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
References: <472287@nixpkgs.nixlore.dev> <472287.patch.5c9949667461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472287#discussion_r4343173063
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-package/default.nix b/pkgs/build-support/rust/build-rust-package/default.nix
> @@ -111,7 +112,7 @@ lib.extendMkDerivation {
>            cargoDeps
>          else if cargoLock != null then
>            importCargoLock cargoLock
> -        else if args.cargoHash or null == null then
> +        else if cargoHash == null then

I'm terribly sorry for making the incorrect suggestion about replacing the `finalAttrs.cargoHash` with `args.cargoHash`.

During local testing, I found the following runcaught edge case:

Reproducer:
```nix-repl
nix-repl> lib = import ./lib                     
nix-repl> pkgs = import ./. { }                  
nix-repl> pkgs.ripgrep
«derivation /nix/store/6syp47m4fp8z5wqp1naipsr2rs8mdvcy-ripgrep-15.2.0.drv»

nix-repl> pkgs.ripgrep.cargoHash
"sha256-AqizStE9ICd6mNDZWdeXg6dHuTiY+B0TNauQQYWUa84="

nix-repl> pkgs.ripgrep.cargoDeps
«derivation /nix/store/q0994m2gb0axkbzs8i8qncn36igmlz0p-ripgrep-15.2.0-vendor.drv»

nix-repl> pkgs.ripgrep.overrideAttrs { cargoHash = null; }
«derivation /nix/store/4rhsayxykw3sxiwnavd1pwqh87zqgirl-ripgrep-15.2.0.drv»

nix-repl> (pkgs.ripgrep.overrideAttrs { cargoHash = null; }).cargoDeps
«derivation /nix/store/nwvp61xrx6c4qk3bg7rgdg4zpircy0g3-ripgrep-15.2.0-vendor.drv»

nix-repl> (pkgs.ripgrep.overrideAttrs { cargoHash = null; }).cargoDeps.vendorStaging
«derivation /nix/store/ijj5l3fd28yg6bsjya4vl39waqk9z9jy-ripgrep-15.2.0-vendor-staging.drv»

nix-repl> (pkgs.ripgrep.overrideAttrs { cargoHash = null; }).cargoDeps.vendorStaging.outputHash
null
```
When a package constructed with `buildRustPackage` with a valid `cargoHash` is overridden with `.overrideAttrs { cargoHash = null; }`, assertions against the `null` value inside both `buildRustPackage` and `fetchCargoVendor`, will be skipped, leaving the `fetchCargoVendor`-constructed `cargoDeps` without `outputHash` (`outputHash = null`) and without internet access.
```
ripgrep> requests.exceptions.ConnectionError: HTTPSConnectionPool(host='static.crates.io', port=443): Max retries exceeded with url: /crates/aho-corasick/1.1.4/download (Caused by NameResolutionError("HTTPSConnection(host='static.crates.io', port=443): Failed to resolve 'static.crates.io' ([Errno -3] Temporary failure in name resolution)"))
ripgrep> """
ripgrep> 
ripgrep> The above exception was the direct cause of the following exception:
ripgrep> 
ripgrep> Traceback (most recent call last):
ripgrep>   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 429, in <module>
ripgrep>     main()
ripgrep>     ~~~~^^
ripgrep>   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 425, in main
ripgrep>     subcommand_func()
ripgrep>     ~~~~~~~~~~~~~~~^^
ripgrep>   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 416, in <lambda>
ripgrep>     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
ripgrep>                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ripgrep>   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 171, in create_vendor_staging
ripgrep>     pool.starmap(download_tarball, tarball_args_gen)
ripgrep>     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ripgrep>   File "/nix/store/g845nf5n494fbynbqrd4gnn4vmmk63lc-python3-3.14.8-env/lib/python3.14/multiprocessing/pool.py", line 375, in starmap
ripgrep>     return self._map_async(func, iterable, starmapstar, chunksize).get()
ripgrep>            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
ripgrep>   File "/nix/store/g845nf5n494fbynbqrd4gnn4vmmk63lc-python3-3.14.8-env/lib/python3.14/multiprocessing/pool.py", line 774, in get
ripgrep>     raise self._value
ripgrep> requests.exceptions.ConnectionError: None: Max retries exceeded with url: /crates/aho-corasick/1.1.4/download (Caused by NameResolutionError("None: Failed to resolve 'static.crates.io' ([Errno -3] Temporary failure in name resolution)"))
error: Cannot build '/nix/store/ijj5l3fd28yg6bsjya4vl39waqk9z9jy-ripgrep-15.2.0-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gqw81bl5w5dhsv5hczf9w5ljp239iasj-ripgrep-15.2.0-vendor-staging
       Last 25 log lines:
       >     raise ConnectionError(e, request=request)
       > requests.exceptions.ConnectionError: HTTPSConnectionPool(host='static.crates.io', port=443): Max retries exceeded with url: /crates/aho-corasick/1.1.4/download (Caused by NameResolutionError("HTTPSConnection(host='static.crates.io', port=443): Failed to resolve 'static.crates.io' ([Errno -3] Temporary failure in name resolution)"))
       > """
       >
       > The above exception was the direct cause of the following exception:
       >
       > Traceback (most recent call last):
       >   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 429, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 425, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 416, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/xzc767i80zzsyinwnhn83dnr9bbffrkv-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 171, in create_vendor_staging
       >     pool.starmap(download_tarball, tarball_args_gen)
       >     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/g845nf5n494fbynbqrd4gnn4vmmk63lc-python3-3.14.8-env/lib/python3.14/multiprocessing/pool.py", line 375, in starmap
       >     return self._map_async(func, iterable, starmapstar, chunksize).get()
       >            ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
       >   File "/nix/store/g845nf5n494fbynbqrd4gnn4vmmk63lc-python3-3.14.8-env/lib/python3.14/multiprocessing/pool.py", line 774, in get
       >     raise self._value
       > requests.exceptions.ConnectionError: None: Max retries exceeded with url: /crates/aho-corasick/1.1.4/download (Caused by NameResolutionError("None: Failed to resolve 'static.crates.io' ([Errno -3] Temporary failure in name resolution)"))
       For full logs, run:
         nix log /nix/store/ijj5l3fd28yg6bsjya4vl39waqk9z9jy-ripgrep-15.2.0-vendor-staging.drv
error: Cannot build '/nix/store/nwvp61xrx6c4qk3bg7rgdg4zpircy0g3-ripgrep-15.2.0-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/hvw3gica1p0sk1lpqcdz040f79xr9adn-ripgrep-15.2.0-vendor
error: Build failed due to failed dependency
error: Cannot build '/nix/store/4rhsayxykw3sxiwnavd1pwqh87zqgirl-ripgrep-15.2.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/v0ansbfqldnpflgwrjq98pw3ysds2l8q-ripgrep-15.2.0
error: Build failed due to failed dependency
```
The reason why it is alright to use `finalAttrs.cargoHash` in the condition here is because this is essentially the last branch (the `else` of all conditions that choose the direction), and all previous conditions check `args` instead of `finalAttrs`. Packages not constructed with the `cargoHash`-based `fetchCargoVendor` will go through previous conditions no matter what `finalAttrs.cargoHash` is.

My previous concern would have been valid if we were referencing `finalAttrs.cargoVendorDir`, which will change the direction and breaks `cargoDeps` overriding.
```suggestion
        else if finalAttrs.cargoHash == null then
```
