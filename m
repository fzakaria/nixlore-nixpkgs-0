From: "stapelberg" <stapelberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyjwkest: remove 'future' dependency to fix build
Date: Mon, 01 Dec 2025 17:03:00 +0000
Message-ID: <466877.c3597764424@nixpkgs.nixlore.dev>
In-Reply-To: <466877@nixpkgs.nixlore.dev>
References: <466877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466877#issuecomment-3597764424
X-GitHub-Login: stapelberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review said:
```
% NIX_PATH=nixpkgs=channel:nixos-25.11 nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
 * [new branch]                master     -> refs/nixpkgs-review/0
$ git worktree add /home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs bd98643a3d635d6aa945af300c5742d1a6539dc0
Preparing worktree (detached HEAD bd98643a3d63)
HEAD is now at bd98643a3d63 python3Packages.warp-lang: 1.9.1 -> 1.10.0 (#462195)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2310325-4068853187/tmp2dhnzrkn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2310325-4068853187/tmp2dhnzrkn -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
2 packages added:
python313Packages.oic (init at 1.7.0) python313Packages.pyjwkest (init at 1.4.2)

4 packages updated:
python3.12-oic python3.12-pyjwkest python3.12-rucio rucio


$ nix build --file /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2310325-4068853187/tmp2dhnzrkn' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2310325-4068853187/tmpypi0l42v.nix --argstr attrs-path /home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/attrs.nix
--------- Report for 'x86_64-linux' ---------
10 packages built:
python312Packages.oic python312Packages.oic.dist python312Packages.pyjwkest python312Packages.pyjwkest.dist rucio rucio.dist python313Packages.oic python313Packages.oic.dist python313Packages.pyjwkest python313Packages.pyjwkest.dist

Logs can be found under:
/home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/logs


$ /nix/store/n5s95aq6my065mxv8nywdp24afqmk48q-nix-2.31.2/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2310325-4068853187/tmpypi0l42v.nix --argstr attrs-path /home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/attrs.nix --nix-path 'nixpkgs=/home/michael/.cache/nixpkgs-review/rev-23044e19cbc0bdcb8807d91de5ff3dd5c3aa6660/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2310325-4068853187/tmp2dhnzrkn' /nix/store/ihslwbxj0y8jv0730zn2qna5vjn90pl3-nixpkgs-review-3.5.1/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix

```
