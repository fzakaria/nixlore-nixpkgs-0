From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 08 Nov 2025 18:40:40 +0000
Message-ID: <446679.rc2507064515@nixpkgs.nixlore.dev>
In-Reply-To: <446679.rc2507022956@nixpkgs.nixlore.dev>
References: <446679@nixpkgs.nixlore.dev> <446679.rc2507022956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679#discussion_r2507064515
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2571,7 +2571,7 @@ with pkgs;
>  
>    cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
>  
> -  ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
> +  ckb-next = kdePackages.callPackage ../tools/misc/ckb-next { };

Done. Used `qt6`/`qt6Packages` as I saw applicable. Also moved it to `by-name`.

./ci/nixpkgs-vet.sh master
```
Using HEAD commit 0d2ba1acef8545dc078e13afafb1a905f4d06b17
Creating Git worktree for the HEAD commit in /tmp/nix-shell-82865-1571987213/tmp.s1fNb6MFMA/merged.. Done
Fetching base branch master to compare against.. c467fef3524c4d74b6aeb6c0ef90329561dd09c6
Creating Git worktree for the base branch in /tmp/nix-shell-82865-1571987213/tmp.s1fNb6MFMA/base.. Done
Merging base branch into the HEAD commit in /tmp/nix-shell-82865-1571987213/tmp.s1fNb6MFMA/merged.. 87cd528e78f62064c565d6245dd9909a4bf88b28
Running nixpkgs-vet..
this derivation will be built:
  /nix/store/b131vyv04hssj412ws4z96slyr45mvnx-nixpkgs-vet.drv
these 10 paths will be fetched (5.39 MiB download, 20.92 MiB unpacked):
  /nix/store/d31b404dkz0z9jk53y5ppfq2bsvl398a-nix-2.32.2
  /nix/store/xghcfng5a1s9690ny04z4ckaqi8pyxbz-nix-2.32.2
  /nix/store/92ms5lw87m38057jznga61cs49nmzr50-nix-cmd-2.32.2
  /nix/store/9cimjqf84j94q4wpzpjh3jm9byvznzgh-nix-expr-2.32.2
  /nix/store/bgawslnidn724chg7zk95c6r373wjy9l-nix-fetchers-2.32.2
  /nix/store/qhsihscq8sb3sv37qxp7amyss3a790v7-nix-flake-2.32.2
  /nix/store/74m02mxr9isxlalpbxai2kawmg6gzps3-nix-main-2.32.2
  /nix/store/bsd4afzz8c00dksbhcs05jshydwaxx8y-nix-store-2.32.2
  /nix/store/nn5fi439n98l1gdaag8mlnrcsln2ik3b-nix-util-2.32.2
  /nix/store/gfq8nxyr5ih7bzi67kfn9swjh0hsjjix-nixpkgs-vet-0.1.4
copying path '/nix/store/gfq8nxyr5ih7bzi67kfn9swjh0hsjjix-nixpkgs-vet-0.1.4' from 'https://cache.nixos.org'...
copying path '/nix/store/nn5fi439n98l1gdaag8mlnrcsln2ik3b-nix-util-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bsd4afzz8c00dksbhcs05jshydwaxx8y-nix-store-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/bgawslnidn724chg7zk95c6r373wjy9l-nix-fetchers-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/74m02mxr9isxlalpbxai2kawmg6gzps3-nix-main-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/9cimjqf84j94q4wpzpjh3jm9byvznzgh-nix-expr-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/qhsihscq8sb3sv37qxp7amyss3a790v7-nix-flake-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/92ms5lw87m38057jznga61cs49nmzr50-nix-cmd-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xghcfng5a1s9690ny04z4ckaqi8pyxbz-nix-2.32.2' from 'https://cache.nixos.org'...
copying path '/nix/store/d31b404dkz0z9jk53y5ppfq2bsvl398a-nix-2.32.2' from 'https://cache.nixos.org'...
building '/nix/store/b131vyv04hssj412ws4z96slyr45mvnx-nixpkgs-vet.drv'...
Validated successfully
/nix/store/hwx3frzv73j63ki9cq0d5vhpdzjj3l76-nixpkgs-vet
Cleaning up.. Done
```
nixpkgs-review rev HEAD
```
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   9c9d1a889480..c467fef3524c  master     -> refs/nixpkgs-review/0
$ git worktree add /home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs c467fef3524c4d74b6aeb6c0ef90329561dd09c6
Preparing worktree (detached HEAD c467fef3524c)
Updating files: 100% (49719/49719), done.
HEAD is now at c467fef3524c joplin-cli: 3.4.12 -> 3.5.1 (#459664)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs nixpkgs-overlays=/tmp/tmpjf640jhz -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 0d2ba1acef8545dc078e13afafb1a905f4d06b17
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs nixpkgs-overlays=/tmp/tmpjf640jhz -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
ckb-next (0.6.2 → 0.6.2-source-2025-09-25)

warning: ignoring the client-specified setting 'system', because it is a restricted setting and you are not a trusted user

$ nix build --file /nix/store/n7wf34ag2lnvqsgq4hclh79qy55qyqcq-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs nixpkgs-overlays=/tmp/tmpjf640jhz' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdjvd1eay.nix --argstr attrs-path /home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/attrs.nix
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
--------- Report for 'x86_64-linux' ---------
1 package built:
ckb-next

Logs can be found under:
/home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/logs


$ /nix/store/rqn7v98b071xg19iyrz3qzlby8nwmqh3-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs --argstr nixpkgs-config-path /tmp/tmpdjvd1eay.nix --argstr attrs-path /home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/attrs.nix --nix-path 'nixpkgs=/home/infinity/.cache/nixpkgs-review/rev-0d2ba1acef8545dc078e13afafb1a905f4d06b17/nixpkgs nixpkgs-overlays=/tmp/tmpjf640jhz' /nix/store/n7wf34ag2lnvqsgq4hclh79qy55qyqcq-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```
