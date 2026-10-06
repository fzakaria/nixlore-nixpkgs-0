From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: request a minimal flake.nix
Date: Tue, 06 Oct 2026 03:15:31 +0000
Message-ID: <570710.c6008599059@nixpkgs.nixlore.dev>
In-Reply-To: <570710@nixpkgs.nixlore.dev>
References: <570710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570710#issuecomment-6008599059
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review`, not sure if this worked correctly but it didn't throw any errors

```bash
[reap@jager:~/Desktop/nixpkgs]$ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 570710 --eval local"

[...]

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=2 ed1607ddac80b4ed2d3497b5fddb9cc9f2c0dd62:refs/nixpkgs-review/0
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Compressing objects: 100% (2/2), done.
remote: Total 2 (delta 1), reused 0 (delta 0), pack-reused 0 (from 0)
Unpacking objects: 100% (2/2), 924 bytes | 924.00 KiB/s, done.
From github.com:NixOS/nixpkgs
 + 09bc12e4f822...ed1607ddac80 ed1607ddac80b4ed2d3497b5fddb9cc9f2c0dd62 -> refs/nixpkgs-review/0  (forced update)
$ git worktree prune
$ git worktree add /home/reap/.cache/nixpkgs-review/pr-570710-1/nixpkgs a8d28492c0d4df59bf73a95473c26bf4cc5ca65e
Preparing worktree (detached HEAD a8d28492c0d4)
Updating files: 100% (54836/54836), done.
HEAD is now at a8d28492c0d4 Revert "treewide: drop unused lua input" (#570699)
Local evaluation for computing rebuilds
$ nix-eval-jobs --workers 6 --max-memory-size 2048 --no-instantiate --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570710-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/nix-shell-3112222-1141814834/tmplxa7lp23' --no-allow-import-from-derivation --expr 'import /nix/store/39kxik7srx43xc2hwwbk49ccycsxrx4q-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
$ git checkout ed1607ddac80b4ed2d3497b5fddb9cc9f2c0dd62
Previous HEAD position was a8d28492c0d4 Revert "treewide: drop unused lua input" (#570699)
HEAD is now at ed1607ddac80 Merge 3df0b1b4cd65fb9f250f98cb3b88ab8e65528126 into a8d28492c0d4df59bf73a95473c26bf4cc5ca65e
$ nix-eval-jobs --workers 6 --max-memory-size 2048 --no-instantiate --meta --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570710-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/nix-shell-3112222-1141814834/tmplxa7lp23' --no-allow-import-from-derivation --expr 'import /nix/store/39kxik7srx43xc2hwwbk49ccycsxrx4q-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/listPackages.nix { systems = builtins.fromJSON '"'"''"'"'["x86_64-linux"]'"'"''"'"'; pkgs = null; }'
--------- Impacted packages on 'x86_64-linux' ---------
$ nix-eval-jobs --workers 6 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/reap/.cache/nixpkgs-review/pr-570710-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3097343-1490419539/nix-shell-3112222-1141814834/tmplxa7lp23' --no-allow-import-from-derivation --expr '(import /nix/store/39kxik7srx43xc2hwwbk49ccycsxrx4q-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/nix-shell-3097343-1490419539/nix-shell-3112222-1141814834/tmp65syc2bl; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/570710
--------- Report for 'x86_64-linux' ---------
Logs can be found under:
/home/reap/.cache/nixpkgs-review/pr-570710-1/logs

$ /nix/store/1mv3qz005gkbalxfghk4y3s8ayv4d2dl-bash-interactive-5.3p15/bin/bash
```
