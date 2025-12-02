From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Tue, 02 Dec 2025 16:52:31 +0000
Message-ID: <466877.c3603025108@nixpkgs.nixlore.dev>
In-Reply-To: <466877@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#issuecomment-3603025108
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review output for the updated PR:
```
NIX_PATH=nixpkgs=channel:nixos-25.11 nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs b4f59db7583ec331051831a679eda8f3b5c62c24
Preparing worktree (detached HEAD b4f59db7583e)
HEAD is now at b4f59db7583e dependabot-cli: 1.78.1 -> 1.79.0 (#467075)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2581069-2185922591/tmpq1hi5t6n -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff dbefe89d9e3c8cad3d417754bbb819963f97be99
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2581069-2185922591/tmpq1hi5t6n -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
2 packages added:
python313Packages.oic (init at 1.7.0) python313Packages.pyjwkest (init at 1.4.4)

4 packages updated:
python3.12-oic python312Packages.pyjwkest (1.4.2 → 1.4.4) python3.12-rucio rucio


$ nix build --file /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2581069-2185922591/tmpq1hi5t6n' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2581069-2185922591/tmpw441wr3k.nix --argstr attrs-path /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/attrs.nix
--------- Report for 'x86_64-linux' ---------
10 packages built:
python312Packages.oic python312Packages.oic.dist python312Packages.pyjwkest python312Packages.pyjwkest.dist rucio rucio.dist python313Packages.oic python313Packages.oic.dist python313Packages.pyjwkest python313Packages.pyjwkest.dist

Logs can be found under:
/home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/logs


$ /nix/store/n5s95aq6my065mxv8nywdp24afqmk48q-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2581069-2185922591/tmpw441wr3k.nix --argstr attrs-path /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/attrs.nix --nix-path 'nixpkgs=/home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2581069-2185922591/tmpq1hi5t6n' /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99]$ 
exit
$ git worktree remove -f /home/michael/.cache/nixpkgs-review/rev-dbefe89d9e3c8cad3d417754bbb819963f97be99/nixpkgs
NIX_PATH=nixpkgs=channel:nixos-25.11 nix-shell -p nixpkgs-review --run   259,03s user 11,96s system 122% cpu 3:40,73 total

```
