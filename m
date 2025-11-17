From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/resolved: RFC42 style settings
Date: Mon, 17 Nov 2025 20:19:50 +0000
Message-ID: <445089.c3543684376@nixpkgs.nixlore.dev>
In-Reply-To: <445089@nixpkgs.nixlore.dev>
References: <445089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445089#issuecomment-3543684376
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I had a shot at this a while back in #416720 but it has stalled a little it seems.
> > I would be happy to close it if we are moving ahead with this implementation.
> 
> How does it differ from this impl?

The implementation in https://github.com/NixOS/nixpkgs/pull/416720 makes use of some tooling for systemd for defining values and such. This allows for things like using boolean true or "yes" for booleans, as systemd supports. 

It uses options for the settings overall, but at present it does not have submodules for specific options, rather validating the keys and settings in one go using nixpkgs systemd type checking tooling. This means individual options such as `LLMNR` do not show as options, and hence have no description. I do not consider this an issue; the canonical source of information on an option being the man page anyway, but others may prefer having the option and its description.

The approach of this PR's impl and that of  https://github.com/NixOS/nixpkgs/pull/416720 are not fundamentally incompatible, and could be merged largely. That may be over complicating things, I am not sure.

As best I can tell, the question is should we be using a submodule and various defined submodules, or using nixpkgs systemd tooling for validating an arbitrarily nested attrset. Or systemd tooling to validate set of submodules?
