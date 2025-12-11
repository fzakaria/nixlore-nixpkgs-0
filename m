From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fooyin
Date: Thu, 11 Dec 2025 19:00:02 +0000
Message-ID: <467288.c3643357857@nixpkgs.nixlore.dev>
In-Reply-To: <467288@nixpkgs.nixlore.dev>
References: <467288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/467288#issuecomment-3643357857
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This should be a fine temporary fix
> > environment.systemPackages = [
> >   (pkgs.fooyin.overrideAttrs {
> >     postPatch = ''
> >       substituteInPlace src/utils/starrating.cpp \
> >         --replace-fail '.arg(alignment);' '.arg(alignment.toInt());'
> >     '';
> >   })
> > ];
> 
> This doesn't make any difference on my end.

@xfzv odd, it compiles successfully for me with this postPatch, I tested it right now on the nixos 25.11 branch you are on.
