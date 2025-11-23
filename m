From: "douzebis" <douzebis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yb: init at 0.1.0
Date: Sun, 23 Nov 2025 18:54:27 +0000
Message-ID: <464310.c3568238762@nixpkgs.nixlore.dev>
In-Reply-To: <464310@nixpkgs.nixlore.dev>
References: <464310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464310#issuecomment-3568238762
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran nixpkgs-review and the result was like so:
```
[nix-shell:~/code/nixpkgs]$ nixpkgs-review pr 464310
No GitHub token provided via GITHUB_TOKEN variable. Falling back to local evaluation.
Tip: Install the `gh` command line tool and run `gh auth login` to authenticate.
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/464310/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 35, done.
remote: Counting objects: 100% (25/25), done.
remote: Compressing objects: 100% (11/11), done.
remote: Total 35 (delta 17), reused 14 (delta 14), pack-reused 10 (from 3)
Unpacking objects: 100% (35/35), 277.96 KiB | 4.34 MiB/s, done.
From https://github.com/NixOS/nixpkgs
   42519c856720..f79946d9d3e8  master     -> refs/nixpkgs-review/0
$ git worktree add /home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs f79946d9d3e8b5eb32e11485237c808871d5f931
Preparing worktree (detached HEAD f79946d9d3e8)
Updating files: 100% (49988/49988), done.
HEAD is now at f79946d9d3e8 jjui: 0.9.5 -> 0.9.6 (#464339)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs nixpkgs-overlays=/tmp/tmpja1r_kie -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 64e8a727f502fb91e5d3a70483a5934ef9eec48f
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs nixpkgs-overlays=/tmp/tmpja1r_kie -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
1 package added:
yb (init at 0.1.0)


$ nom build --file /nix/store/mczvfw1ybbzkl9jx08w9c680zf3ql8c4-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs nixpkgs-overlays=/tmp/tmpja1r_kie' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs --argstr nixpkgs-config-path /tmp/tmpju_4_n3c.nix --argstr attrs-path /home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/attrs.nix
Finished at 19:41:58 after 1s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/464310
--------- Report for 'x86_64-linux' ---------
2 packages built:
yb yb.dist

Logs can be found under:
/home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/logs

warning: 'http://nix-cache-cust-stg-par-a.localhost' does not appear to be a binary cache
warning: 'http://nix-cache-cust-stg-par-b.localhost' does not appear to be a binary cache
warning: 'http://nix-cache-cust-stg-par-c.localhost' does not appear to be a binary cache
warning: 'http://nix-cache-cust-stg-par-a.localhost' does not appear to be a binary cache
warning: 'http://nix-cache-cust-stg-par-b.localhost' does not appear to be a binary cache
warning: 'http://nix-cache-cust-stg-par-c.localhost' does not appear to be a binary cache

$ /run/current-system/sw/bin/nom-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs --argstr nixpkgs-config-path /tmp/tmpju_4_n3c.nix --argstr attrs-path /home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/attrs.nix --nix-path 'nixpkgs=/home/frederic-ruget/.cache/nixpkgs-review/pr-464310-10/nixpkgs nixpkgs-overlays=/tmp/tmpja1r_kie' /nix/store/mczvfw1ybbzkl9jx08w9c680zf3ql8c4-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix
this path will be fetched (1.14 MiB download, 7.06 MiB unpacked):
  /nix/store/35yc81pz0q5yba14lxhn5r3jx5yg6c3l-bash-interactive-5.3p3
copying path '/nix/store/35yc81pz0q5yba14lxhn5r3jx5yg6c3l-bash-interactive-5.3p3' from 'https://cache.nixos.org'
```
