From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Factor out the NixOS `meta.maintainers` module
Date: Sun, 10 Aug 2025 11:59:29 +0000
Message-ID: <431450.c3172577246@nixpkgs.nixlore.dev>
In-Reply-To: <431450@nixpkgs.nixlore.dev>
References: <431450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431450#issuecomment-3172577246
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Q: Is the intended use case to allow out-of-tree module configurations (flake-parts, home-manager, nix-darwin, treefmt-nix, nixvim, etc) to use nixpkgs' maintainer module without having to implement their own?

They could if they wish. In flake-parts, we use a division into repositories instead, but the other projects could choose to do so if it suits them, but they are of course free to implement their own / continue to user their own.
The real reason is Modular Services.

> Are they also a non-nixos module configuration?

Yes, a service module can be portable by making its systemd definitions conditional on `options?systemd`.


> it seems these modules are intended to be imported into a `services` submodule hosted by NixOS, nix-darwin, etc?

Correct. I don't think nix-darwin has an implementation yet, but that is an RFC 163 goal, yes.



> Q: I assume `modules/` is intended to house all kinds of generic and/or non-nixos modules that end up being maintained in nixpkgs?

Correct. The directory nested inside is meant to reflect the module class, where `generic/` is just a less alarming representation of the `null` class whose modules fit anywhere.




> would it ever make sense to move the nixos modules to `modules/nixos`?

If we want to pull an RFC 140 by-name, then that would be a contender.
I feel like the `nixos` directory doesn't have quite the same degree of unnecessary chaos that `pkgs` did, and let's only really open that discussion after we have learned from Modular Services.

Speaking of - would could use `modules/service` as an alternate location for those, if tying them to a (single) package doesn't make sense.

The modules directory is based loosely on the conversation in
- https://github.com/NixOS/nix/issues/6257

I'll put a little README in it.
