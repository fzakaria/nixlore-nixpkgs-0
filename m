From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Tue, 29 Jul 2025 22:44:19 +0000
Message-ID: <426875.c3134284162@nixpkgs.nixlore.dev>
In-Reply-To: <426875@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#issuecomment-3134284162
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm currently having the problem that after `nix-shell -p treefmt`

I assume you mean `nix-shell --run treefmt`?

Using `-p` would enter a shell with the unwrapped treefmt package installed; but we want to use the treefmt wrapped with nixpkgs' config, so we enter the current directory's shell and run `treefmt`.

As @piegamesde said, the shell's pinned version was recently bumped, so your branch is likely using a different version of nixfmt to CI.

Rebasing, then re-running treefmt should help.
