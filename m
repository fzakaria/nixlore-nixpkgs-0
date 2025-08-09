From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: require 'sys/ioctl.ph'; doesn't work
Date: Sat, 09 Aug 2025 15:20:57 +0000
Message-ID: <430927.c3171631630@nixpkgs.nixlore.dev>
In-Reply-To: <430927@nixpkgs.nixlore.dev>
References: <430927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430927#issuecomment-3171631630
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It might make sense to just do this for all header files in glibc, and put it in `$PERL5LIB` by default.
> 
> Do any other distros do this?

I'm not sure, but other distros have a write-able `/usr/include` as well ;-)

> 
> Perhaps a package function like this which can be added to `$PERL5LIB` when needed:
> 
> { stdenv
> , perlPackages
> , headerFiles ? [ ]  # e.g. [ "${pkgs.glibc.dev}/include/sys/syscall.h" ]
> , headerDirs ? [ ]  # e.g. [ "${pkgs.glibc.dev}/include" ]
> }:
> [...]

It sounds like a nice idea, but Is it possible to get `-a` to work? Explicitly listing all perl header files, or directories seems quite error-prone.
