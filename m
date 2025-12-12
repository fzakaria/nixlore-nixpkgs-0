From: "VanDoge" <VanDoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fooyin
Date: Fri, 12 Dec 2025 10:34:17 +0000
Message-ID: <467288.c3645911866@nixpkgs.nixlore.dev>
In-Reply-To: <467288@nixpkgs.nixlore.dev>
References: <467288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467288#issuecomment-3645911866
X-GitHub-Login: VanDoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > This should be a fine temporary fix
> > > environment.systemPackages = [
> > > (pkgs.fooyin.overrideAttrs {
> > > postPatch = ''
> > > substituteInPlace src/utils/starrating.cpp 
> > > --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
> > > '';
> > > })
> > > ];
> > 
> > 
> > This doesn't make any difference on my end.
> 
> [@xfzv](https://github.com/xfzv) odd, it compiles successfully for me with this postPatch, I tested it right now on the nixos 25.11 branch you are on.

fixed it for me as well on unstable
