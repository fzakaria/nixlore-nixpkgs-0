From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] venator: init at 1.0.4
Date: Sat, 06 Dec 2025 22:46:59 +0000
Message-ID: <428403.c3621322693@nixpkgs.nixlore.dev>
In-Reply-To: <428403@nixpkgs.nixlore.dev>
References: <428403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428403#issuecomment-3621322693
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is failing to build on linux and Darwin.

https://hydra.nixos.org/eval/1820756?filter=venator&compare=1820690&full=
```sh
       > Running phase: buildPhase
       > Traceback (most recent call last):
       >   File "/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 336, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 127, in create_vendor_staging
       >     cargo_lock_toml = load_toml(lockfile_path)
       >   File "/nix/store/v007ac9m8zj5a15s4n3lpdavn5z1vbdw-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 23, in load_toml
       >     with open(path, "rb") as f:
       >          ~~~~^^^^^^^^^^^^
       > FileNotFoundError: [Errno 2] No such file or directory: 'Cargo.lock'
```
