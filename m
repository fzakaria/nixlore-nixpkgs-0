From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: pin `tree-sitter` to 0.24.0
Date: Sun, 31 Aug 2025 02:25:50 +0000
Message-ID: <438719.c3239691197@nixpkgs.nixlore.dev>
In-Reply-To: <438719@nixpkgs.nixlore.dev>
References: <438719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438719#issuecomment-3239691197
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i got this runtime error after building with nixpkgs-review:

Thanks for testing!

Hm, I can reproduce that when I'm running from within the nixpkgs-review shell, however when outside the nixpkgs-review shell I **cannot** reproduce that.

The easiest way to test this is to run `realpath results/keymap-drawer-x86_64-linux/bin/keymap` within the shell, then copy the output into another terminal that isn't in a nixpkgs-review shell.

I also tried this in a manually entered pure shell, in an attempt to see if something impure on my system was effecting it. However, I was unable to reproduce the issue there either:

```
$ nix-shell --pure

[nix-shell:~/nixpkgs/pr]$ /nix/store/g38blawan2lr2bvhyrrykqlismwjh5cd-python3.13-keymap-drawer-0.22.1/bin/keymap --help
usage: keymap [-h] [-v] [-d] [-c CONFIG] {draw,parse,dump-config} ...
```

I wonder what's special about the nixpkgs-review shell that it causes (or highlights) this issue... I don't think I've ever tested this package from within the nixpkgs-review shell before, so it is highly likely that this is a pre-existing issue, unrelated to this PR.
