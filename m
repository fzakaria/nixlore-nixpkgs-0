From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Sat, 14 Mar 2026 14:56:35 +0000
Message-ID: <498543.r3948919914@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#pullrequestreview-3948919914
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> > Here's a few other things that I feel might be worth doing (either in this PR or separately):
> > […]
> > 2. add a new attribute for the node alias (the only part of the config that is mandatory), have it default to what is set in the config (for both ergonomics and backwards-compatibility)
> 
> I do not understand, what do you want more than `services.radicle.settings.node.alias`?

I can also see a future where it will not be mandatory anymore, just saying.

> > ```
> > 3. support configuring followed nodes:
> >    
> >    * add an optional attrset of alias=nid to be added via `rad follow --alias $alias $nid` before the `radicle-node` service is started
> >    * similarly, add an optional set of unfollowed nodes
> >    * add an option to remove all follows that are not explicitly configured (at the moment, it also seems possible to just clean all follows and re-add the wanted ones, but IDK if that may break in the future)
> > ```
> 
> > (I'd also like to configure seeded repos similarly to follows, but, since I'm just starting off with radicle, I am not yet sure if that carries unforseen side effects)
> 
> An option to declaratively configure follows and seeds (with their policy) can be helpful indeed, but:
> 
>     * it is not trivial to write and test, it would be better in another PR indeed.
> 
>     * I'm not sure `rad` yet provides a machine-friendly (eg. JSON) output that would enable us to get the list of follows/seeds, at least my old 1.1.0 `rad seed` does not seem to be able to provide that.
>       @lorenzleutgeb, WDYT?

Declarative configuration is something that I would love to see in Radicle. The question just is which state should be covered (of course Nix folks want to cover as much as possible and I empathize with that), and how/whether it would be merged with the contents of the DB.

JSON output is something we would like to see in Radicle, and which frequently is requested on radicle.zulipchat.com.

I would very much like to invite you to contribute these features to Radicle first before building them using Nix in Nixpkgs (with semantics that might then differ from an implementation in Radicle and cause confusion).
