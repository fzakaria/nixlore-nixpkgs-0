From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Improve chicken and egg cross compilation
Date: Wed, 11 Nov 2026 19:13:25 +0000
Message-ID: <571984.c6804959304@nixpkgs.nixlore.dev>
In-Reply-To: <571984@nixpkgs.nixlore.dev>
References: <571984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571984#issuecomment-6804959304
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jmbaur what was causing the darwin build failures. I understand if things were broken in cross-builds, but the PR title and description make it sounds like non-cross builds would be unchanged.
> 
> For example:
> 
> ```
>     # libchicken is given an @rpath install name below, which csc links eggs
>     # against, so they need an rpath to find it.
>     "LINKER_OPTIONS=-headerpad_max_install_names -Wl,-rpath,$(lib)/lib"
> ```
> 
> I just want to get an idea of the problems we should be looking out for. Was this due to the output changes?

The Darwin failures were due to a mistaken `fixDarwinDylibNames` I had included in `nativeBuildInputs` for the chicken derivation itself. The snippet you have above allows for egg derivations cross built from darwin to linux to work, without it those derivations fail to build with `nursery is too small` issues due to the wrong libchicken being used, it's the same class of bug as fc314560d220bf28108faa78093484e6c7d9e449 in chicken-core
