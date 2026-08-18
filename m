From: "hauskens" <hauskens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infisical: move to pkgs/by-name
Date: Tue, 18 Aug 2026 13:43:48 +0000
Message-ID: <551194.c5329052214@nixpkgs.nixlore.dev>
In-Reply-To: <551194@nixpkgs.nixlore.dev>
References: <551194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551194#issuecomment-5329052214
X-GitHub-Login: hauskens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @SchahinRohani !

I have usually run `nixpkgs-review pr --post-result <pr>` which lands me in a shell where i can test the package, but running it against this PR it does not seem to build it automatically. I'm not so experienced in this, so im not sure what causes this behavior and if its intended to be like this, maybe you know what is going on here?

Here is how the log looks, where it says `Nothing to be built`:
```bash
-> Fetching eval results from GitHub actions
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs 51165f97c6d0d8021c56fa73cc90c69adee56e86:refs/nixpkgs-review/0
From https://github.com/NixOS/nixpkgs
   49bb86bebf86..51165f97c6d0  51165f97c6d0d8021c56fa73cc90c69adee56e86 -> refs/nixpkgs-review/0
$ git worktree prune
$ git worktree add /home/hausken/.cache/nixpkgs-review/pr-551194-2/nixpkgs 51165f97c6d0d8021c56fa73cc90c69adee56e86
Preparing worktree (detached HEAD 51165f97c6d0)
Updating files: 100% (53895/53895), done.
HEAD is now at 51165f97c6d0 Merge 9409436a4f5af23cd5f6679a34d0955fc4f0ad8a into d87f39367b425d41dbc91ee6e6c5fd8a8a7c0334
Nothing to be built.

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/551194
Logs can be found under:
[/home/hausken/.cache/nixpkgs-review/pr-551194-2/logs](file:///home/hausken/.cache/nixpkgs-review/pr-551194-2/logs)
```
Inside the shell i could run this and see the package works:
```bash
[nix-shell:~/.cache/nixpkgs-review/pr-551194-2]$ ls
attrs.nix  nixpkgs  report.json  report.md

[nix-shell:~/.cache/nixpkgs-review/pr-551194-2]$ nix run ./nixpkgs#infisical -- --version
infisical version 0.43.110
```
However im not sure why it was not built automatically when running `nixpkgs-review`
