From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Fri, 11 Sep 2026 22:38:46 +0000
Message-ID: <535319.c5641434201@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5641434201
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Peronia I could reproduce your `mkdir` error in the beginning but after
> 
>     1. `rm -rf /var/lib/crowdsec`
> 
>     2. `sudo systemd-tmpfiles --create`
> 
>     3. `sudo systemctl restart crowdsec`
>        works fine for me.
> 
> 
> Your data directory shouldn't have the prefix `/var/lib/private` it should have the prefix `/var/lib/crowdsec` instead because we don't use the generated state directories from `DynamicUser` anymore.
> 
> Hm... so basically the best solution is to clean up the data directory but I'm unsure what the best approach would be for this:
> 
>     * Should I add check in the setup script itself if `/var/lib/crowdsec` is a symlink and automatically remove it?
> 
>     * Should I just add a warning for `nixos-rebuild`?

Yeah `/var/lib/crowdsec` is a symlink on my side. This changed with this new version? I only renamed the targed behind the symlink...
I would add a warning. Normally it is save to delete `/var/lib/crowdsec` correct? Only generated content is here? But to be safe I would NOT delete anything by default.
