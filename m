From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: make --diff works with 'dry-activate'
Date: Tue, 24 Feb 2026 23:22:07 +0000
Message-ID: <493808.c3955287024@nixpkgs.nixlore.dev>
In-Reply-To: <493808@nixpkgs.nixlore.dev>
References: <493808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493808#issuecomment-3955287024
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I noticed a possible incompatibility with `sudo-rs` in this branch, this isn't related to this pull request specifically but is slightly concerning; when pulling this nixpkgs branch and switching to it I got this warning on activation: `sudo: preserving the entire environment is not supported, '--preserve-env' is ignored` since I set `security.sudo-rs.enable = true;`
> 
> Will need to look into what is using `sudo --preserve-env` later, and why.

Not related to this PR, but this one: https://github.com/NixOS/nixpkgs/pull/491848.

This is going to probably be fixed in https://github.com/NixOS/nixpkgs/pull/493085. I would appreciate some tests here if possible @Elec3137.

But just FYI, I don't support `sudo-rs` or `doas` or whatever. Supporting `nixos-rebuild-ng` with `sudo` is already difficult enough on its own (the code that manipulates the environment for `sudo` is probably one of the most complicated parts of `nixos-rebuild-ng`, especially when we include remote support). I would happily accept patches to fix the issues, but I also will not make `sudo` support worse just because it breaks `sudo-rs` or `doas`.
