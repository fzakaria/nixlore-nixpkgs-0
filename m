From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP][HELP] python3Packages.shazamio: 0.8.1 -> 0.8.1-unstable-2026-08-12; unbreak; python3Packages.dataclass-factory: renamed to adaptix; python3Packages.adaptix: 2.16 -> 3.0.0b12
Date: Sat, 15 Aug 2026 04:14:08 +0000
Message-ID: <551811.c5300477665@nixpkgs.nixlore.dev>
In-Reply-To: <551811@nixpkgs.nixlore.dev>
References: <551811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551811#issuecomment-5300477665
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No AI/Automation was used in this PR (It wasn't able to help me correctly).

Heh, the more good ya get the less good AI is at saving time (-;

You've gotten very far with following documentation and chasing errors!

Notes from a quick skim of currently proposed changes;

- `pkgs/development/python-modules/shazamio/default.nix` likely needs the `src.hash` updated too
- I think the [build failure](https://github.com/NixOS/nixpkgs/actions/runs/31586308087/job/94080936494#step:7:489) is because [`shasamio.src.tag` was changed to `.version`](https://github.com/NixOS/nixpkgs/pull/551811/changes#diff-16e6207bb3a6599514610f8f2289b7e7000ad622e1218a376e788ffa31ddd8e3R62)

Tip for exploring preexisting packages and things, an interactive `repl` and then using `:e <some-package>` will open an editor when able, ex;
```bash
nix repl --impure --expr '{ pkgs = (import <nixpkgs> { }).pkgs; }'
```
```
nix-repl> :e pkgs.python3Packages.uv-build 
```
I tried on my end to do a sloppy `overrideAttrs` but it is late on my end and different build errors were popped on my device
