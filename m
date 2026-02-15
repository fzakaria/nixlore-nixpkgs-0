From: "dstremur" <dstremur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb3: 3.0.1 -> 3.8.3
Date: Sun, 15 Feb 2026 13:13:44 +0000
Message-ID: <488435.c3904428695@nixpkgs.nixlore.dev>
In-Reply-To: <488435@nixpkgs.nixlore.dev>
References: <488435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488435#issuecomment-3904428695
X-GitHub-Login: dstremur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@majkrzak Thanks for taking interest in this.
I have updated the PR to the newest version but I can't get it to build.
If you want to have a go at it here's my error
``` 
error: current package believes it's in a workspace when it's not:
current:   /nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/catalog_cache/Cargo.toml
workspace: /nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/Cargo.toml

this may be fixable by adding `catalog_cache` to the `workspace.members` array of the manifest located at: /nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/Cargo.toml
Alternatively, to keep it out of the workspace, add the package to the `workspace.exclude` array, or add an empty `[workspace]` table to the package's manifest.
Traceback (most recent call last):
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
    main()
    ~~~~^^
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
    subcommand_func()
    ~~~~~~~~~~~~~~~^^
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
    "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
                             ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
    copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 229, in copy_and_patch_git_crate_subtree
    crate_manifest_path = find_crate_manifest_in_tree(git_tree, crate_name)
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 191, in find_crate_manifest_in_tree
    res = try_get_crate_manifest_path_from_mainfest_path(manifest_path, crate_name)
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 177, in try_get_crate_manifest_path_from_mainfest_path
    metadata = get_manifest_metadata(manifest_path)
  File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 172, in get_manifest_metadata
    output = subprocess.check_output(cmd)
  File "/nix/store/73mwy44y8qkwnczcpj64xfrcmv1vgl8i-python3-3.13.11-env/lib/python3.13/subprocess.py", line 472, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
               **kwargs).stdout
               ^^^^^^^^^
  File "/nix/store/73mwy44y8qkwnczcpj64xfrcmv1vgl8i-python3-3.13.11-env/lib/python3.13/subprocess.py", line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command '['cargo', 'metadata', '--format-version', '1', '--no-deps', '--manifest-path', '/nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/catalog_cache/Cargo.toml']' returned non-zero exit status 101.
error: Cannot build '/nix/store/fx99z8yq5cb0r4450ls0fp3sanriaip5-influxdb3-3.8.1-vendor.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/6nh924biqwjbam44hg3c7vh9sb4fph7r-influxdb3-3.8.1-vendor
       Last 25 log lines:
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 337, in <lambda>
       >     "create-vendor": lambda: create_vendor(vendor_staging_dir=Path(sys.argv[2]), out_dir=Path(sys.argv[3]))
       >                              ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 294, in create_vendor
       >     copy_and_patch_git_crate_subtree(git_tree, pkg["name"], crate_out_dir)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 229, in copy_and_patch_git_crate_subtree
       >     crate_manifest_path = find_crate_manifest_in_tree(git_tree, crate_name)
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 191, in find_crate_manifest_in_tree
       >     res = try_get_crate_manifest_path_from_mainfest_path(manifest_path, crate_name)
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 177, in try_get_crate_manifest_path_from_mainfest_path
       >     metadata = get_manifest_metadata(manifest_path)
       >   File "/nix/store/ngr5wcnamzmmwjfqssasqn7gsb317w32-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 172, in get_manifest_metadata
       >     output = subprocess.check_output(cmd)
       >   File "/nix/store/73mwy44y8qkwnczcpj64xfrcmv1vgl8i-python3-3.13.11-env/lib/python3.13/subprocess.py", line 472, in check_output
       >     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
       >            ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                **kwargs).stdout
       >                ^^^^^^^^^
       >   File "/nix/store/73mwy44y8qkwnczcpj64xfrcmv1vgl8i-python3-3.13.11-env/lib/python3.13/subprocess.py", line 577, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['cargo', 'metadata', '--format-version', '1', '--no-deps', '--manifest-path', '/nix/store/3ys0clayvw2x42blm7czwl3xkc31knva-influxdb3-3.8.1-vendor-staging/git/c7612d1a8cadb59c0183896524f51ebe44515623/catalog_cache/Cargo.toml']' returned non-zero exit status 101.
       For full logs, run:
         nix log /nix/store/fx99z8yq5cb0r4450ls0fp3sanriaip5-influxdb3-3.8.1-vendor.drv
error: Cannot build '/nix/store/lbbixggcgdp60d7jhwpja6pipvfn7scd-influxdb3-3.8.1.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/x3g6f1nj6l8qlxixksm1lf6yypvdzp9p-influxdb3-3.8.1
```
