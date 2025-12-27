From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darkman: 2.0.1 -> 2.2.0
Date: Sat, 27 Dec 2025 14:42:28 +0000
Message-ID: <472351.c3694019199@nixpkgs.nixlore.dev>
In-Reply-To: <472351@nixpkgs.nixlore.dev>
References: <472351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472351#issuecomment-3694019199
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I trierd to run `nixpkgs-review` but it is failing. I am not sure what the issue is:
>
> ```shell
> ~/s/f/nixpkgs ❯ nix run nixpkgs#nixpkgs-review -- pr --print-result https://github.com/NixOS/nixpkgs/pull/472351
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/472351/head:refs/nixpkgs-review/1
> $ git worktree add /home/labellson/.cache/nixpkgs-review/pr-472351-2/nixpkgs 007e6ccf11c5526e62b534f7360336b9b3b86e20
> Preparing worktree (detached HEAD 007e6ccf11c5)
> Updating files: 100% (50285/50285), done.
> HEAD is now at 007e6ccf11c5 codex-acp: 0.6.0 -> 0.7.3 (#472223)
> $ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/labellson/.cache/nixpkgs-review/pr-472351-2/nixpkgs nixpkgs-overlays=/tmp/tmpcvbw0zwx -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
> https://github.com/NixOS/nixpkgs/pull/472351 failed to build: Failed to list packages: nix-env failed with exit code -9
> $ git worktree remove -f /home/labellson/.cache/nixpkgs-review/pr-472351-2/nixpkgs
> ```
The `nix-env failed with exit code -9` usually means that it ran out of memory. Previously it did evaluation locally which required way too much memory and now that is done in CI. Maybe you ran nixpkgs-review from an older nixpkgs revision, try running it from unstable if you get this error in the future:
```bash
nix run github:NixOS/nixpkgs/nixos-unstable#nixpkgs-review -- pr --print-result https://github.com/NixOS/nixpkgs/pull/472351
```
