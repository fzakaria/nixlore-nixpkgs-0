From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell: mv plugins under by-name/, add nushell.withPlugins via makeBinaryWrapper, add nixos nushell module
Date: Sun, 26 Jul 2026 15:47:59 +0000
Message-ID: <543446.c5084206470@nixpkgs.nixlore.dev>
In-Reply-To: <543446@nixpkgs.nixlore.dev>
References: <543446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543446#issuecomment-5084206470
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @TLATER I do have it added to environment.shells and I have pkgs.nushell directly set as my shell in users.users. it works fine.

I believe you. The issues caused by this are subtle, you might write them off as small bugs in other software. But enable an option that requires POSIX eval, and watch ssh not function properly, flatpaks not resolving xdg apps, `nix-index` not working, ... We also get a lot of confused people on the discourse who set nu as their login shell who don't understand the implications.

The nushell book [has instructions on how to make it work properly](https://www.nushell.sh/book/configuration.html#configuring-nu-as-a-login-shell), which I'd make a warning point to, with the disclaimer that this configuration needs to be updated every time you `nixos-rebuild` on NixOS.

The above honestly doesn't seem worth the effort to me over using a POSIX shell for non-interactive shells, and `exec`-ing into nu for interactive ones; the only difference is the cosmetic effect of your `/etc/passwd` entry saying `nu` instead of `dash`.

That last bit is definitely opinion. It's fine to make that users' choice, but I don't like it being an *uninformed* decision, or having to help people who omit the fact that they broke their init files when asking for help, so if we're greenlighting this it should come with ample, unmissable warning.
