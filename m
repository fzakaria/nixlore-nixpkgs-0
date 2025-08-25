From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove nixfmt from update scripts' shebangs
Date: Mon, 25 Aug 2025 16:38:23 +0000
Message-ID: <433588.c3220962824@nixpkgs.nixlore.dev>
In-Reply-To: <433588@nixpkgs.nixlore.dev>
References: <433588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433588#issuecomment-3220962824
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a consistent shebang across all the update scripts is a meaningful increase in consistency and quality. Since it relies on an ambient `nix-shell` (or some other mechanism) all of the issues from https://github.com/NixOS/nixpkgs/issues/425551 apply.

In that issue, @infinisil suggests something like the following (with an appropriate number of `../`'s):
```
#!/usr/bin/env nix-shell
#!nix-shell --expr 'with import ../../../../ci {}; with pkgs; mkShellNoCC { packages = [ <list of packages> ]; }
```
That accomplishes the following:

1. Pinned `nixpkgs` that gets updated regularly
2. Consistent `config` imports (no aliases)
3. Tools like `treefmt` and `nixpkgs-vet` that are configured for Nixpkgs use (only somewhat relevant for update scripts, but more can be added)

This all sums up, in my mind, to a greater chance that the update script will work.
