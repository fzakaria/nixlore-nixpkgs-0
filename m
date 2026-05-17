From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Sun, 17 May 2026 23:41:30 +0000
Message-ID: <428084.c4472878966@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4472878966
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Responding to @Ericson2314’s comments separately.)

> I really do not appreciate the Flakes comparison --- it doesn't actually make any sense.
> 
> Flakes was implemented in the Nix repo, but experimented in a bazillion other repos right away, without any migration strategy. And of course there was a ton of winking and nodding of a "who care if it is experimental, go use it!" sirt The inertia of out-of-tree usage is what has gotten Flakes to the defacto-stable state.
> 
> Modular services is a within-Nixpkgs experiment. No externally written modular services are promised anything. We've had plenty of within-Nixpkgs experimentation before, it's how most of the abstractions within Nixpkgs have happened. (Home manager or Nix Darwin might experimentally consume modular services within Nixpkgs, but that's roles reversed only 2 repos, and thus completely different.)
> 
> And besides, what is the alternative here? That was spend a bazlllion meetings trying to imagine what the perfect modular services looks like? Come on --- that's clearly never going to work, or even happen. The only way this gets done is to make it a community project where we iteratively figure out the right design, and probably tackle lots of tech debt in the process before the right design becomes possible.
>
> Anyone that has processes concerns should lay out a _positive_ vision for how a project like this _ought_ to go about. It's simple not good enough to just say "not like this, not like that" and enshrine the shitty status quo of singleton services because no methodology is good enough --- no Nixpkgs NIMBYism, please.

I hope that at least one of the options I suggested in my previous comments counts as a positive vision:

1. Focusing on instancing rather than portability, as I alluded to:

   > […] I believe conflating these two goals is most of why modular services have been somewhat controversial. One of the goals is a performance/architecture/flexibility win for NixOS, the other one is attempting to aim towards a somewhat unrealized bespoke abstraction layer over widely different systems that doesn’t provide any inherent benefit to NixOS. […]
   >
   > Coupling solutions to modular instantiation and an abstraction around service definitions could make sense if we had a compelling design for the latter, but I’m not wholly convinced a good service‐manager‐portable form of the latter is even possible, and from what I’ve seen I believe that modular services currently don’t make any meaningful progress on that front and would require at least major breaking changes to do so. So I worry designing around that goal will hold back progress on improving evaluation performance and instancing flexibility for NixOS modules.

2. Focusing on portability of the relatively system‐independent configuration file generation, rather than the OS‐specific service layer:

   > > Speaking to @7c6f434c’s point, it does seem to me that if we’re talking about portability and sharing code between different systems, trying to make service management portable is the wrong layer, and that what would allow a lot of practical deduplication between NixOS, Home Manager, nix-darwin is just focusing on the other end and decoupling configuration generation by itself. That code usually is very similar between platforms and unnecessarily duplicated between projects. Since I believe platform‐specific glue in modules is inevitable, focusing on the part that doesn’t touch on OS‐specific abstractions would have the biggest returns for portability and shared logic without requiring a novel abstraction layer.
   >
   > I think that this approach to portability would be much easier to reuse directly in other projects and involve much fewer questions about maintenance burden, what to support in‐tree, and the effects on the development model of other projects. I can easily see nix-darwin and other projects significantly reducing their code duplication with NixOS with that. (Home Manager is a bit more complicated, since per‐user configuration can often look quite different.) I think it would also change what a mass migration looks like quite significantly, so we should probably decide how we’re going to approach instancing and better modularity for NixOS, and portability of service configuration generation code, before starting to boil the ocean for it.

3. Pursuing a portable service abstraction in an object‐capability fashion akin to the Nix model, by isolating services fully by default to avoid the “inconsistent baseline”, and only poking holes in a way that can be done portably or appropriately ruled out when unsupported:

   > To provide an interface that truly abstracts over these kinds of differences rather than one that offers the bare minimum as a leaky abstraction and then leaves the rest to explicit case analysis would be tantamount to designing a service manager ourselves and then implementing it in terms of existing ones. I am not sure whether that is possible to do well, but if it is, I believe that would look like treating the service execution environment like the Nix build sandbox – smoothing away differences by offering as little as possible by default, with bespoke restricted users and as much system functionality sandboxed away as possible, and selectively exposing only what is needed.
   >
   > […]
   >
   > I think a service management approach that treats services as maximally hermetic and isolated by default while exposing object‐capability‐style affordances to wire them up to the rest of the system as needed would be a very worthy research project, compelling for portability and security and distributed deployment, a better fit for the Nix model than the current status quo of NixOS and its use of systemd, and could potentially even (though I’m less confident in this) be productively implemented with adapters to existing service managers.
4. Pursuing portable service definitions as a standalone project that can be adopted across the ecosystem, rather than being tied to Nix:

   > If upstreams code against some platform interface, then the options for making their software work on different platforms are for upstreams to support multiple platform interfaces, or to implement the same interface across multiple platforms (e.g. something like InitWare), or to create a standard abstraction that can be coded against, implemented, and reused across many upstreams and consumers. Maintaining our own bespoke abstraction layers that upstreams aren’t going to adopt and that therefore require duplicating their work on our own is not the kind of thing that has gone well in the past or is sustainable, IMO – see, for example, scripted initrd and scripted networking; I think embracing native platform tooling and working with upstreams for the functionality we need has been a marked improvement in NixOS maintainability.

Of course, some of these are more ambitious than others, and some of them are closer to R&D projects than things we can mass‐migrate NixOS to in the short term. But that’s inevitable when I’m pointing out that modular services is coupling several ambitious goals together, some of which have serious design challenges and greatly differing effects on the ecosystem; the right positive vision to pursue depends on which goals have priority, and some are easier than others.

Incrementalism is great, but I do see some concrete comparisons to flakes here. Coupling together multiple tricky and not inherently related goals is one of them, but more saliently: a lot of people pointed out design issues with flakes, which were often brushed off by saying that they could be incrementally fixed and improved along the way. That doesn’t work for fundamental things that would require significant backwards‐incompatible changes to fix, though, as I talked about for portability in my previous comments; designing an abstraction in a sufficiently tricky and diverse space does require *some* upfront design work to achieve a sound foundation.

(Of course, flakes having skipped that step before adoption, those design issues have never been addressed, so it’s not surprising that people are reluctant to see non-trivial adoption of modular services in the presence of known design issues – and I admit I confess I was surprised to see “Rather than hiding that, I figured it would be more valuable to be upfront about that, because I believe it is symptomatic of a larger gap in portability that I have intended to make more visible by adding support for modular services on the Home Manager side.” as a rationale for exposing a known‐problematic design as a visible end‐user feature in https://github.com/nix-community/home-manager/pull/9264.)

> > Which makes no sense because the only init system fleshed out in this repo is systemd.
> 
> That is just one motivation for modular services. Another, more basic one, is having more than one instance for a service. Right now, for example, you get _one_ postgresql and must use separate logical DBs within it. Even if we never support anything but systemd, there are still a bunch of reasons why we would like to lift this annoying restriction and allow as many or few postgresql services to be run as one wants. It's not the 1990s anymore --- everyone knows that Singletons are Bad.

Sure. But if the priority is solving instancing and avoiding singletons, not portability to non‐systemd systems, then it can be solved much more directly and I doubt that people would be nearly as concerned. It would be much easier to define a systemd/Linux‐specific service definition interface that supports modular imports and instancing, the modules would be more compatible with existing NixOS services, and we could even benefit from systemd’s standard instancing mechanisms.

If the priority is service instancing and eval time improvements for NixOS, and modular services’s design is blocking those on figuring out a portability story that has serious issues right now, that I’m personally sceptical can be made to work acceptably, and that gives people reasonable worries about the distribution of maintenance burden and expectations of support, then that seems like a reason not to couple the two together, rather than a reason that people discussing the issues with the portability story are holding back instancing – it’s not reasonable to keep responding to criticism of the portability story by bringing up instancing, which so far nobody has expressed any objection to, when there is no need to tie the two together.

> Then let's add support for that? Surely it shouldn't be hard since regular services also support it?

Handling users for services is not just a matter of adding additional structure on top, precisely because of portability issues; I went into detail about this in my review at https://github.com/nix-darwin/nix-darwin/pull/1765#pullrequestreview-4260049352 and my further comments just above at https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4472875537.

Things being easy in regular services that only support systemd doesn’t mean they’re easy in the modular services context where deriving the benefits of portability requires common functionality to work reasonably consistently across diverse service managers – and in the case of systemd, the most idiomatic and secure functionality used widely in NixOS for this purpose is also some of the least portable.
