From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Tue, 14 Jul 2026 10:31:57 +0000
Message-ID: <540863.c4968191965@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4968191965
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260714103157.AmGz3WYwFWgvb-z4v-l7DnaSuV3VHUs6ZJ_iClyj1m0@z>

> > we lose the ability to express compositions via .services that would have been portable. [...] Wouldn't this severely impede usability?
> 
> what do you mean by usability there?

We'd lose the ability to compose services in a platform-agnostic way, even if portability is solved at the leaves.

> faux portability

In e.g. the C world, portability is a spectrum. Would be good to refine our terminology
- inherently portable: simple usages that are not impeded by any platform supported by Nixpkgs
- portable: module that works on many platforms/service managers. I don't like that the unqualified form of the term is weaker, but I don't know what to name this.
- faux portable: module that evaluates and builds but does not meet expectations, e.g. is broken, or insecure on a production platform

> i would be inclined to call that faux portability, and would consider that counter to usability, myself.

I agree, but the difference is that the faux portability is solvable by making the expectations explicit, whereas the platform-dependent wiring could be hard to back out of.

"usability" can be argued both ways and holds for both, so the underlying question is one of prioritization.

> becomes able to handle more services without environment-specific config

Exactly, so what we're looking at is a four-way trade-off between
1. ease of multi-service composition,
2. correctness and security,
3. desire to avoid "layer violations",
4. delivering portable modular services with minimal feature set. (shorter path to production-worthiness)

Building out (4) seems like a no brainer, takes work, but I think we're getting better at it.
Layer violation is an argument that I find to be quite weak in the context of a monorepo.
Composition and correctness are least negotiable.

So to me the actual tradeoff is between 3 and 4. A design point that approaches this differently would be one where a module can declare on its own which platforms it supports. This still satisfies correctness, but also composition and early delivery.
