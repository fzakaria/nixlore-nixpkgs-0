From: "Peronia" <Peronia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Tue, 08 Sep 2026 07:58:44 +0000
Message-ID: <535319.c5581420154@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5581420154
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I tested it and got this (old data are in place):
> > `Sep 08 09:04:13 host crowdsec[234185]: time="2026-09-08T09:04:13+02:00" level=fatal msg="while setting up trace directory: mkdir /var/lib/crowdsec: file exists"`
> > So I renamed `/var/lib/private/crowdsec` and restart the service:
> > ```
> > Sep 08 09:08:33 host (crowdsec)[234896]: crowdsec.service: Failed to set up mount namespacing: /var/lib/private/crowdsec/data: No such file or directory
> > Sep 08 09:08:33 host (crowdsec)[234896]: crowdsec.service: Failed at step NAMESPACE spawning /nix/store/jiy3s0jf438kb0mvp3plpr0fag69jrfn-crowdsec-1.7.8/bin/crowdsec: No such file or directory
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > So I don't know what to do.
> > Also I noticed that the service will try always to restart. I was at restart counter 1820. In my opinoin that has no effect.
> 
> Have you tried an rebuild? I've got the same incident a few months ago and after deleting or renaming the files I was needed to rebuild so NixOS will create the files again.

Good point, I tried it with the same error (during and after build).
I'm using rev `b471c3e0f11792ba1e968df28f054e2bcd8cf6ba` in flake.lock for this branch. So it seems to be the latest.
