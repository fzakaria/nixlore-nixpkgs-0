From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 19:15:01 +0000
Message-ID: <574160.c6749044337@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6749044337
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But… can ssh-ng be used at all today? You are arguing it's preferable to leave ssh-ng unusable in 99% of the usecases. That's ultimately your choice, but OK.
> 
> I remember someone adding explicitly support for `ssh-ng` since we didn't support it before (#499820). So I assume it is working for someone the way it currently is, unless `--no-sig-checks` is a new flag.

It's not a new flag but I am genuinely surprised this can even work out. As we said, nixos-rebuild *do not* sign things today, therefore, OP would have to use substitution only (signed paths by construction) *OR* build on the target only.

> 
> > I can add such a flag if you are willing to take it.
> 
> Adding as an environment variable would probably be the easiest way to get this merged, especially if there is some way to remove it later.

Could we make it a constant thing and have a NixOS module flag to let people opt-in otherwise it becomes a bit annoying and defeating to pass an extra flag all the time IMO?
