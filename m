From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: 2025.1.5526-1 -> 2026.0.5677-1
Date: Mon, 31 Aug 2026 16:11:28 +0000
Message-ID: <558407.c5481086549@nixpkgs.nixlore.dev>
In-Reply-To: <558407@nixpkgs.nixlore.dev>
References: <558407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558407#issuecomment-5481086549
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to find out which revision broke it using `nixpkgs-multiverse` (https://nixmultiverse.com/?q=aws-workspaces)

The last good `aws-workspaces@nixos-unstable` revision was from 2026-08-23 @ [nixos-26.11pre1060451.56c02bc00adc](https://releases.nixos.org/?prefix=nixos/unstable/nixos-26.11pre1060451.56c02bc00adc/). This commands works: `NIXPKGS_ALLOW_UNFREE=1 nix run 'github:fzakaria/nixpkgs-multiverse#2026-08-23-56c02bc00adc.aws-workspaces' --impure`.

The first failing `aws-workspaces@nixos-unstable` revision was from 2026-08-26 @ : [nixos-26.11pre1062397.9fbb54b33e91](https://releases.nixos.org/?prefix=nixos/unstable/nixos-26.11pre1062397.9fbb54b33e91/). This commands does not work: `NIXPKGS_ALLOW_UNFREE=1 nix run 'github:fzakaria/nixpkgs-multiverse#2026-08-26-9fbb54b33e91.aws-workspaces' --impure` (it never connects once the credentials are submitted, it stays blocked at `Generating streaming requirements...`).

~~Now trying to find out how to which dependency broke it... if you have a clue on how to do that, feel free to let me know.~~

I bisected it to this commit (PR #554614):
```
❯ git bisect bad
103cb3a0b62b1d0a4560d265cdfbc0af064f6767 is the first 'bad' commit
commit 103cb3a0b62b1d0a4560d265cdfbc0af064f6767 (HEAD)
Merge: f5971c132377 6c17a0593637
Author: Vladimír Čunát <v@cunat.cz>
Date:   Tue Aug 25 15:57:30 2026 +0000

    staging-next 2026-08-20 (#554614)
```
I tried then to run:
```
$ git merge-base f5971c132377 6c17a0593637
2aad47b9aff970c0066c7732679bb1a0272840a7
$ git bisect start 6c17a0593637c5147bfd278c4ce083b1c715b576 2aad47b9aff970c0066c7732679bb1a0272840a7
```
But I had to cancel it, it started to compile many things... and it was too slow on my laptop.
