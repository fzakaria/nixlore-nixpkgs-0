From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module-backed config file generation exposed beyond NixOS
Date: Fri, 18 Sep 2026 18:59:00 +0000
Message-ID: <564656.c5734794102@nixpkgs.nixlore.dev>
In-Reply-To: <564656@nixpkgs.nixlore.dev>
References: <564656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/564656#issuecomment-5734794102
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sounds like [`home.file`](https://nix-community.github.io/home-manager/usage/dotfiles.html#advanced-file-behavior) from home-manager, no?

whoops, thanks for attending me to the thread title not having properly aligned with my intent. `home.file`, aside from being specific to Home Manager, is a somewhat generic utility, straight-up taking a path.

the intent here is specifically to generate config files specific to a specific package, i.e. parametrized by something like the service's `.settings`.

> how I fix this in wrappers, is through a config file option: https://github.com/Lassulus/wrappers/blob/main/modules/zsh/module.nix#L289 sadly this depends on pkgs right now.

i mean, if `pkgs.nginx` were to expose functionality mapping from some `settings` to such a generated config file, i feel like this might then be acceptable? how would you see the considerations at `wrappers` to compare there, if you already had the dep anyway? as in, is this an IFD thing?
