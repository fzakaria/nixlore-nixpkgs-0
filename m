From: "breakds" <breakds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.vllm: enhance CLI UX
Date: Thu, 13 Nov 2025 07:03:06 +0000
Message-ID: <460701.c3525889768@nixpkgs.nixlore.dev>
In-Reply-To: <460701@nixpkgs.nixlore.dev>
References: <460701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460701#issuecomment-3525889768
X-GitHub-Login: breakds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about the late update. Everything works on my side.
```
 nixpkgs-review pr 460701 --extra-nixpkgs-config '{ cudaSupport = true; }'
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/460701/merge:refs/nixpkgs-review/1
remote: Enumerating objects: 1280, done.
remote: Counting objects: 100% (950/950), done.
remote: Compressing objects: 100% (340/340), done.
Receiving objects: 100% (1280/1280), 1.50 MiB | 10.53 MiB/s, done.
remote: Total 1280 (delta 795), reused 656 (delta 607), pack-reused 330 (from 2)
Resolving deltas: 100% (825/825), completed with 234 local objects.
From https://github.com/NixOS/nixpkgs
   bc1d72d0a7bc..8e5d9f91681b  master                 -> refs/nixpkgs-review/0
 + 708bdddcf6b1...d6fa34d42671 refs/pull/460701/merge -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/breakds/.cache/nixpkgs-review/pr-460701-2/nixpkgs 8e5d9f91681b1d30405f2fbfafdf90d3e90aa1cb
Preparing worktree (detached HEAD 8e5d9f91681b)
Updating files: 100% (49783/49783), done.
HEAD is now at 8e5d9f91681b n8n: 1.117.3 -> 1.118.2 (#460541)
Local evaluation for computing rebuilds
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/breakds/.cache/nixpkgs-review/pr-460701-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-229839-0/nix-shell
-582507-0/tmp2us92a8_ -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff d6fa34d426719734ade9eef28001d03a1a84ad4f
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/breakds/.cache/nixpkgs-review/pr-460701-2/nixpkgs nixpkgs-overlays=/tmp/nix-shell-229839-0/nix-shell
-582507-0/tmp2us92a8_ -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
--------- Impacted packages on 'x86_64-linux' ---------
9 packages updated:
python3.12-flashinfer python3.12-kserve python3.12-torchrl python3.12-vllm python3.13-flashinfer python3.13-kserve python3.13-torchrl python3.13-vllm vllm


$ nix build --file /nix/store/sxklwl5p7ajncf575ivgav8zjbjs9rmp-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/breakds/.cache/nixpkgs-review/pr-460701-2/nixpkg
s nixpkgs-overlays=/tmp/nix-shell-229839-0/nix-shell-582507-0/tmp2us92a8_' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox rela
xed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/breakds/.cache/nixpkgs-review/pr-460701-2/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-229839-0/nix-shell-582507-0/tmpf09o8zl9.nix --argstr attrs-pat
h /home/breakds/.cache/nixpkgs-review/pr-460701-2/attrs.nix --option substitute false --builders ''

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/460701
--------- Report for 'x86_64-linux' ---------
16 packages built:
python312Packages.flashinfer python312Packages.flashinfer.dist python312Packages.kserve python312Packages.kserve.dist python312Packages.torchrl python312Packages.torchrl.dist vllm vllm.dist python313Packages.flashinfer pyth
on313Packages.flashinfer.dist python313Packages.kserve python313Packages.kserve.dist python313Packages.torchrl python313Packages.torchrl.dist python313Packages.vllm python313Packages.vllm.dist
```
