From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-cuda: add cudaCapabilities argument
Date: Sat, 02 May 2026 18:57:25 +0000
Message-ID: <515928.c4364506547@nixpkgs.nixlore.dev>
In-Reply-To: <515928@nixpkgs.nixlore.dev>
References: <515928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515928#issuecomment-4364506547
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

``````bash
[reap@jager:~/Desktop/nixpkgs-cuda-pr]$  nix run nixpkgs#nixpkgs-review -- pr 515928 --no-shell  

================================================================================
PR #515928: release-cuda: add cudaCapabilities parameter
================================================================================
Author: 81reap
Branch: 81reap:release-cuda-cudaCapabilities -> NixOS:master
State: open

Description:
----------------------------------------
Adds an optional `cudaCapabilities` parameter to `pkgs/top-level/release-cuda.nix`. When non-null, it's merged into the default `nixpkgsArgs.config`, scoping evaluation to the given GPU compute capabilities. Default behaviour is preserved (parameter defaults to `null`).

### Motivation

`release-cuda.nix` already evaluates for `aarch64-linux`, but `config.cudaCapabilities` is left at the default — which targets dGPU architectures (sm_50 / 60 / 70 / 75 / 80 / 86 / 89 / 90). The resulting closure doesn't match the store paths consumed by NVIDIA Jetson users on aarch64-linux:

- Jetson Xavier: `sm_72`
- Jetson Orin: `sm_87`
- Jetson Thor: `sm_110`

### Test plan

This is an eval-only change; the parameter defaults to `null` so existing callers see no behavioural difference.

```
$ nix-instantiate --eval --strict --expr \
    'builtins.attrNames (builtins.functionArgs (import ./pkgs/top-level/release-cuda.nix))'
[ "cudaCapabilities" "nixpkgsArgs" "supportedSystems" "varian

... (truncated)
----------------------------------------

Files changed (1 files):
  - pkgs/top-level/release-cuda.nix
================================================================================

-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs --depth=2 393b1e193ba9f9183df24f5c24138fa18a9f08a6:refs/nixpkgs-review/0
remote: Total 0 (delta 0), reused 0 (delta 0), pack-reused 0 (from 0)
$ git worktree prune
$ git worktree add /home/reap/.cache/nixpkgs-review/pr-515928-1/nixpkgs 393b1e193ba9f9183df24f5c24138fa18a9f08a6
Preparing worktree (detached HEAD 393b1e193)
HEAD is now at 393b1e193 Merge ab4fa5d077c917414921e7cdbf7470e8cfec06f5 into e9d5d591991953c284827ec1d50f70af873d7ad9
Nothing to be built.
``````
