From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Fri, 11 Dec 2026 10:17:41 +0000
Message-ID: <540863.c7617180937@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-7617180937
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@eveeifyeve](https://github.com/eveeifyeve):
> 
> > The issues I see with this pr is context switching and sync issues across the ecosystems. Because lets say a modular service was created in a pr and wants let's say set's an option for systemd and finit, how would you do that without upstream that section first? I have to now I have create a pr in finix, merge it first then merge the upstream pr.
> 
> there may be legitimate environment-specific configuration options, but i think the likes of [#577887](https://github.com/NixOS/nixpkgs/pull/577887) / [#583340](https://github.com/NixOS/nixpkgs/pull/583340) may go some way toward tackling this.

With [modular configurations](https://github.com/DigitalBrewStudios/nixpkgs/tree/modular-configurations) I plan to create a way where `systemd`, `openrc`, etc can be just process modules to configure such services, so my assumption is you would just support the options as we do like `(options ? systemd)`, but ideally we want to expose as much info as possible to the module abstractions and leave the systemd for stuff like default targets eg. `multi-user.target`, `default.target`, etc.
