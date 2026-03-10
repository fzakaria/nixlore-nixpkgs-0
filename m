From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: add missing dependency libxcrypt, set strictDeps to true, fix broken test
Date: Tue, 10 Mar 2026 00:43:32 +0000
Message-ID: <491890.c4027839661@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-4027839661
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Maybe this is a good opportunity to set `strictDeps = true;` as well?
> 
> > 
> 
> > Agreed. I have added a separate commit implementing this.
> 
> > 
> 
> > My native and cross-compiled builds still work.
> 
> 
> 
> @magicquark this breaks builds with `withMySQL` set to true and looking at the error log would also at least affect `withLDAP`:

It looks like `libmysqlclient.dev` needs to be added to `nativeBuildInputs` when `withMySQL` is used.

I will review alongside the other options and open a PR.
