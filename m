From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 22 Dec 2025 01:17:40 +0000
Message-ID: <432529.c3679902033@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3679902033
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on selfhostblocks vs PR implementations, i see the PR uses the module system, whereas selfhostblocks looks implemented using plain nix.
i think the module system, while inducing some learning curve, may offer some advantages w.r.t. overriding (`mkForce`) / extending things, so that could be one consideration here. maybe that trade-off could be explored by trying to extend/override things in one versus the other.
the selfhostblocks implementation currently i think does a bit more juggling to explicitly put in overriding of default values, specifically. with the module system i think overriding/extending could essentially come for free.
(`module-interfaces` i think used some hybrid approach between module system and plain nix functions, which may have helped it drop the `.consumer` link, tho as per above its use-case likely seems to not add value over plain functions anyway.)

on the aforementioned common denominator / features question, i think we could work from a concrete example.
let's say we have a hierarchy of contracts based on various feature-levels in the request:

- request for a secret consisting of a specified `owner`
- same, but additionally allowing to specify `mode`

now let's say we have a provider requiring at least the former, so would also have enough info using a request taking the enhanced form.
now let's say our consumer has specified only the `owner`, satisfying the plain form.
could we make that work?

conversely, if the provider wanted at least the enhanced form, could we get our contracts to reject this (despite for docs purposes the selfhostblocks code specifying dummy defaults everywhere)?

if we can tackle such type variance, then i imagine features/extensibility should work out.
