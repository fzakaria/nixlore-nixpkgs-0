From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: 0.92.0 -> 0.111.0
Date: Fri, 06 Mar 2026 20:09:02 +0000
Message-ID: <486323.c4013880270@nixpkgs.nixlore.dev>
In-Reply-To: <486323@nixpkgs.nixlore.dev>
References: <486323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486323#issuecomment-4013880270
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails for me on x86-linux
```
error: Cannot build '/nix/store/bs76igl7mimd3bijz7r85qb1qdvlbw64-codex-0.111.0-vendor.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/z6vl4fg5vh6aw5qn0bmfb5m8i255fh51-codex-0.111.0-vendor
       Last 25 log lines:
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
       >     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
       >                              ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
       >     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 229, in copy_and_patch_git_crate_subtree
       >     crate_manifest_path = find_crate_manifest_in_tree(git_tree, crate_name)
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 191, in find_crate_manifest_in_tree
       >     res = try_get_crate_manifest_path_from_mainfest_path(manifest_path, crate_name)
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 177, in try_get_crate_manifest_path_from_mainfest_path
       >     metadata = get_manifest_metadata(manifest_path)
       >   File "/nix/store/947fhg2a21wqhrcbv2m4vb3m89xmqdpy-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 172, in get_manifest_metadata
       >     output = subprocess.check_output(cmd)
       >   File "/nix/store/ggq9m59gym1lzcrqpqgyqi0gfgrdqqfj-python3-3.13.12-env/lib/python3.13/subprocess.py", line 472, in check_output
       >     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
       >            ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                **kwargs).stdout
       >                ^^^^^^^^^
       >   File "/nix/store/ggq9m59gym1lzcrqpqgyqi0gfgrdqqfj-python3-3.13.12-env/lib/python3.13/subprocess.py", line 577, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['cargo', 'metadata', '--format-version', '1', '--no-deps', '--manifest-path', '/nix/store/9a9zhz6vbmkcn9wmph2vqmlsd4skrbc3-codex-0.111.0-vendor-staging/git/b56cbaa8465e74127f1ea216f813cd377295ad81/crate_universe/test_data/workspace_examples/includes/non-explicit-child/Cargo.toml']' returned non-zero exit status 101.
       For full logs, run:
         nix log /nix/store/bs76igl7mimd3bijz7r85qb1qdvlbw64-codex-0.111.0-vendor.drv
error: Cannot build '/nix/store/zv09p1a1jy49ym11m0sp081npmmc3ljb-codex-0.111.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/yqkmpkj6mg7497jcdzdjby2z0mc4q6x8-codex-0.111.0
error: Cannot build '/nix/store/chwym6g9hv8xr0diy29ysyf2hpsgh4lx-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/xq5vfa6jj3hr43l8j01nflxdmnmyj5aw-review-shell
```
