From: "Darex2094" <Darex2094@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsi686Linux.openldap: test checks won't let it compile on x86_64
Date: Tue, 05 May 2026 01:34:38 +0000
Message-ID: <514113.c4375895405@nixpkgs.nixlore.dev>
In-Reply-To: <514113@nixpkgs.nixlore.dev>
References: <514113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/514113#issuecomment-4375895405
X-GitHub-Login: Darex2094
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > {
> >   nixpkgs.overlays = [
> >     (_: prev: {
> >       openldap = prev.openldap.overrideAttrs {
> >         doCheck = false; # False is a bit more honest on x86_64 systems
> >       };
> >     })
> >   ];
> > }
> 
> Does openldap work alright after this? Or is it an unused dependency for you? I imagine Lutris doesn't really care about LDAP too much.

It has been working fine for me. I executed the tests manually and all of them passed, even in an overnight while loop. I haven't been able to figure out why they fail only during an upgrade - the only thing I can think of is if all the tests, or multiple tests, are firing off highly parallel whereas my scripted loop is running them sequentially.
