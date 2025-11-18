From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brush: 0.2.23 -> 0.3.0
Date: Tue, 18 Nov 2025 03:11:34 +0000
Message-ID: <462726.r3475302320@nixpkgs.nixlore.dev>
In-Reply-To: <462726@nixpkgs.nixlore.dev>
References: <462726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462726#pullrequestreview-3475302320
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This release includes breaking changes.
I will wait to use the merge-bot until the merge restriction for the 25.11 release is unlocked.

---

Building this version on Darwin requires sandbox-relaxed.
When enabled, it raised following error, It may be related to: https://github.com/NixOS/nixpkgs/issues/394972
```
error: Cannot build '/nix/store/3apglq9ll276dar7rsdb3ap8rjwjnnwn-brush-0.3.0-vendor-staging.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/x5nyws8k5a4fsi10w1nkn0zgm11l5flb-brush-0.3.0-vendor-staging
       Last 25 log lines:
       > Traceback (most recent call last):
       >   File "/nix/store/wyykwvcl7xxc3jpsa7wrbm1w8iyaz21w-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 349, in <module>
       >     main()
       >     ~~~~^^
       >   File "/nix/store/wyykwvcl7xxc3jpsa7wrbm1w8iyaz21w-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 345, in main
       >     subcommand_func()
       >     ~~~~~~~~~~~~~~~^^
       >   File "/nix/store/wyykwvcl7xxc3jpsa7wrbm1w8iyaz21w-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 336, in <lambda>
       >     "create-vendor-staging": lambda: create_vendor_staging(lockfile_path=Path(sys.argv[2]), out_dir=Path(sys.argv[3])),
       >                                      ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wyykwvcl7xxc3jpsa7wrbm1w8iyaz21w-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 159, in create_vendor_staging
       >     download_git_tree(url, git_sha_rev, out_dir)
       >     ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/wyykwvcl7xxc3jpsa7wrbm1w8iyaz21w-fetch-cargo-vendor-util/bin/fetch-cargo-vendor-util", line 98, in download_git_tree
       >     subprocess.check_output(cmd)
       >     ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
       >   File "/nix/store/4vf2djkvnhhl1iz6qvf8f30cpdxqxplb-python3-3.13.9-env/lib/python3.13/subprocess.py", line 472, in check_output
       >     return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
       >            ~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       >                **kwargs).stdout
       >                ^^^^^^^^^
       >   File "/nix/store/4vf2djkvnhhl1iz6qvf8f30cpdxqxplb-python3-3.13.9-env/lib/python3.13/subprocess.py", line 577, in run
       >     raise CalledProcessError(retcode, process.args,
       >                              output=stdout, stderr=stderr)
       > subprocess.CalledProcessError: Command '['nix-prefetch-git', '--builder', '--quiet', '--fetch-submodules', '--url', 'https://github.com/zhiburt/expectrl', '--rev', 'a0f4f7816b9a47a191dd858080e8fd80ff71cd96', '--out', '/nix/store/x5nyws8k5a4fsi10w1nkn0zgm11l5flb-brush-0.3.0-vendor-staging/git/a0f4f7816b9a47a191dd858080e8fd80ff71cd96']' returned non-zero exit status 1.
       For full logs, run:
         nix log /nix/store/3apglq9ll276dar7rsdb3ap8rjwjnnwn-brush-0.3.0-vendor-staging.drv
copying path '/nix/store/7niib6al50jnbnxkmx36jvjijrqc5hxm-llvm-21.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/glkwmjxsy4zzqv2kpbhny60yf65pd2rs-ld64-954.16' from 'https://cache.nixos.org'...
copying path '/nix/store/5x868iszdygxxz826y5ifss75pn55ska-clang-21.1.2-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/qwxx8cx22r0ipv94hbsm8ddyiif0rgid-cctools-1010.6-libtool' from 'https://cache.nixos.org'...
copying path '/nix/store/slja30vbdrp8xz1wqam4n4qil6i3fc0g-cctools-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/70f8cv50q1xs9qfqsv47md2ifv04sjqs-rustc-1.90.0' from 'https://cache.nixos.org'...
warning: download buffer is full; consider increasing the 'download-buffer-size' setting
copying path '/nix/store/d087w8rgrjk44w9shgr5phg1sp34mlc2-clang-21.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p24i8vgflj187wip438zhcnxg0wsqlqg-cctools-binutils-darwin-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4' from 'https://cache.nixos.org'...
copying path '/nix/store/qni981ljfadz7xry0n47czc85gnsxnkp-cctools-binutils-darwin-wrapper-1010.6' from 'https://cache.nixos.org'...
copying path '/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2' from 'https://cache.nixos.org'...
copying path '/nix/store/rgaikpzv8czq7pyq8s2fl9aalld11m8w-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/7rprm0jm8cjpf9r137940x0nicnr62m4-cargo-check-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/w81rn3izhbp0yhx6g3b4alkxd46vzs7f-cargo-setup-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/cmm01yfjciwcjyka9n1hqc2a9jzcnn15-stdenv-darwin' from 'https://cache.nixos.org'...
copying path '/nix/store/58qfkg2idgx439l4mwxrd0hdxvrpqk0r-rustc-wrapper-1.90.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yplr33zihm2n3xy5f9qxvg700yjgzyqx-cargo-1.90.0' from 'https://cache.nixos.org'...
copying path '/nix/store/bislm6vxaqs3xjp6c286jk690p87vbwq-auditable-cargo-1.90.0' from 'https://cache.nixos.org'...
error: Cannot build '/nix/store/k6yda4hpbc2ik1rn66m57qn8c8lp1770-brush-0.3.0-vendor.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/z5xq2ddf594ncfsz8na4avd7z9q3awgs-brush-0.3.0-vendor
error: Cannot build '/nix/store/mhqlak12pgbd6jyc1ph45kh6lj4zc6js-brush-0.3.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/na6wplcgh8jimvf73ip11jdzvn1k8870-brush-0.3.0
error: Cannot build '/nix/store/r3lfy7p1137rl89bw423h83z9zd19rmv-review-shell.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/k6h1vai64d3y8ryq3y6d8nx8f61pq1h4-review-shell
1 package failed to build:
brush
```
## sandbox-relaxed

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462726`
Commit: `a4bbb9db386d76d255618be12d50d61fd9b74151`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- brush

## sandbox-enabled

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 462726`
Commit: `a4bbb9db386d76d255618be12d50d61fd9b74151`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- brush

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- brush

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- brush

Reviewed-by: kachick <kachick@users.noreply.github.com>
