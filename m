From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Wed, 06 May 2026 12:56:13 +0000
Message-ID: <517250.c4388208916@nixpkgs.nixlore.dev>
In-Reply-To: <517250@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#issuecomment-4388208916
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This mostly reimplements the service definitions from the blueman package in nix (removing the `systemd.packages` option previously used in the module), with only notable difference being that now the blueman-applet service will run on startup.
> 
> We can set additional options in systemd.services and they are being created as drop ins, no need to copy everything.

This is true, but this PR exists because the drop-in feature was misused, generating duplicate `ExecStart`s. Feel like doing everything explicitly makes for more simple code, although this way has its own drawbacks. 

Should I rewrite to only add additional options?
