From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Mon, 13 Jul 2026 01:41:28 +0000
Message-ID: <540863.c4953691431@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4953691431
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260713014128.fK80Fbu9UYJdVjuN3OX5mXK7nJnZKQVTKQzlPNO5mFA@z>

> now, where that distinction becomes relevant is their whole portability aspect, which i think was kind of their point (at least vis-a-vis nixos services). not all downstream environments consuming modular services would have the privilege to be in the upstream list of conditionals, and if we take a step back, we would also expect the list of conditionals to just grow over time. at some point, we might then just admit: we should probably establish best practices to document how we expect for these (raw) modular services to be consumed, and the best way to do it would really just be to stop special-casing nixos, as this mostly makes any other environment wonder: how should _i_ consume these services, if not like that?
>
> another problem this solves is the new set of questions surrounding this portability aspect: is modular service X usable in my environment? so far we had no answer for that question: one might glean ? systemd in source code, but that would nevertheless raise the next question: did that already cover the home manager case for nixos? what of home manager on darwin? if my environment had no special block there, was that because it never needed any, or because no-one tested it for that system, while consuming the raw modular service might or might not work out of the box?

+1. I worried when [writing "? systemd" in snid](https://github.com/NixOS/nixpkgs/blob/5ae64c8887d1f35c50c166ed85af81cb5df6a741/pkgs/by-name/sn/snid/service.nix#L161-L171), for example, that modular services might just end up being a slightly more flexible alternative to our existing NixOS services, since already that systemd-specific snid code is an opinionated way of running that daemon. There are many plausible ways to run it (socket activation; degrees of hardening; ...).

I see a big value of modular services is facilitating reuse of `pkgs/` across its various downstream users, and encouraging more such usecases. It would be too narrow a scope if we just imagined it as a way to address the known issue of running n instances and duplication between systemd/MacOS.

This PR helps clarify this relationship between modular services and its downstream usecases: NixOS (nixos/) is just one, and `nixos/` feels like the right place for that.
