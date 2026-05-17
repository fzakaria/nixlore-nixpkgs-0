From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Sun, 17 May 2026 23:39:45 +0000
Message-ID: <428084.c4472875537@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4472875537
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I’ll respond to both https://github.com/nix-darwin/nix-darwin/pull/1765#issuecomment-4424998639 and https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-4424740437 here to keep the discussion in one place.)

> @emilazy:
> 
> thanks again for your extensive feedback - and apologies, i should have indeed responded to your primary concerns when (if not before) filing this. given they've been relevant to modular services more broadly than the darwin case, i've responded to a few of them there now, hoping this will also provide for some context to my optimism.
> 
> that said, as someone on nixos rather than mac, i'll admit i've felt out of my depth here. as such, i hadn't personally felt qualified earlier to respond to your feedback at the tracking thread on the darwin-related bits. more importantly tho, your points stand, and for the most part i wouldn't be qualified to say otherwise - it's mostly that in the areas of uncertainty i've been felt more hopeful on this.

Understandable – but I do want to say that I believe that designing a portable services abstraction from a systemd/Linux‐centric starting point is going to have the same kinds of issues that arise from English speakers trying to invent an international auxiliary language. It seems like finit has benefited here from having substantial similiarities to systemd’s fundamental model and implementing some systemd functionality wholesale. If you start with systemd, launchd, and s6-rc as the reference points to abstract over, it quickly becomes apparent just how diverse the service management landscape is and how constrained you are trying to implement a lightweight abstraction layer over them. (Although upstart isn’t relevant any more, throwing its backwards event‐triggered design into that mix may be even more revealing…)

> > That kind of silent exposure and brokenness is not something we ought to expose to users, and this is before it has even tried to tackle the important issues of dependency handling and readiness notification, for which the systemd and launchd stories are completely incompatible. (Though this is already present in the modular services in Nixpkgs: the `php` modular service sets `Type = "notify";` for systemd and an equivalent for finit, but that’s not a concept that exists in launchd.)
> 
> so, maybe this was part of why i'd felt optimistic enough (in spite of my ignorance, and your warnings) to file this, but to users there may be different ways to interface with this:
> 
> 1. directly configuring the 'lowest common denominator' interface (e.g. `process.argv = ...;`). in practice, i would expect this to happen primarily at service definitions in nixpkgs.
> 2. importing aforementioned service definitions from nixpkgs (e.g. `imports = [ pkgs.ghostunnel.services.default ];`), which on the side of a consuming system such as nix-darwin would involve processing the info from that lowest common denominator interface in a way sensible on the system in question, for in as far as applicable. as you note, this comes with no particular guarantees that the service in question has been tweaked for use on the consuming system, and as such is only as good as the expressiveness of that generic interface and the consuming system's ability to handle the info it exposes in a useful manner.
> 3. system-specific options, like some of the ones suggested in this initial draft like `launchd`. for what it's worth, these may just be redundant with the following category.
> 4. raw config using system configuration outside of modular services interfaces, like the blocks conditional on systemd in the service definitions at nixpkgs.[1](#user-content-fn-native-2de5605eeb26abe3e40cb32bcb2b6a56) such config can be either located at system-specific service definitions (as the mentioned nixos-specific blocks - for darwin not touched upon in this PR so far) to fill the gaps by the (current) generic interface, or at the side of the the config of whoever is consuming the system.
> 
> so to more concretely answer:
> 
> > That kind of silent exposure and brokenness is not something we ought to expose to users
> 
> i think we could address this gap by communicating to users the distinction between nixpkgs service definitions at best offering the info from the generic interface, vs system-specific modular service definitions that might complement the upstream definitions to fill their system-specific gaps, providing equivalents to the upstream blocks conditional on systemd.
> 
> as such, users might be made aware whether the service they wanted to consume has been tested for their system, or whether they might have reached the territory of having to tinker with what was available from outside of their native system.
> 
> does that make some sense?
> 
> again, sorry for having rushed this out before doing a better job on the communication front.

I think this understates the problem with (2). It’s not that functionality might be missing to enhance the generic service definition, but that what a system gets may be missing critical configuration required for basic security or correctness.

For something like configuration of a service’s user, there is a fundamental tension between portability and security. Currently, modular services will omit it from the case analysis of unsupported service managers, turning correctly‐written service definitions into security vulnerabilities. To fix that, either we need a portable way to specify service users, or we need “critical extensions” such that service definitions fail when an unsupported service manager is used. The latter would seem to somewhat defeat the point as far as portability goes, and the former is very difficult: as I mentioned in my review, not only is user definition on NixOS and nix-darwin quite different, but on systemd the idiomatic and most secure thing is to avoid defining static users at all whenever possible, and instead use `DynamicUser=`, `StateDirectory=`, etc.; these are very widely used in NixOS at present, but are essentially intractable to implement in any lightweight way in launchd.

Trying to implement a compatible or similar interface for launchd would be a large amount of work that starts to approach our own bespoke implementation of a service manager; omitting support for them would leave nix-darwin users either with insecure services unexpectedly running as `root` and potentially missing the directories, options, and credentials they need to function at all, or else prevent them from using idiomatically‐written services at all; avoiding their use would make things worse for NixOS. (In the limit of “just implement something compatible with the best systemd idioms for launchd”, which unfortunately isn’t possible due to fundamentally differing OS functionality anyway, you may as well skip to consuming systemd `.service` files entirely and not try and do portability at the Nix layer.)

The most tractable approach I can imagine, which could also help address the user services issues you saw with Home Manager, is for services to come “without users”, needing to be wrapped in something that specifies user configuration or having an “object capability” for a user passed down into them from the surrounding OS configuration. Unfortunately, this would be a breaking change, because you could no longer get by with just a `process.argv` to run things as `root` – and it would also increase the amount of external glue required to adapt any given modular service to an OS configuration framework.

Of course, it’s not just users, but *everything* remotely load‐bearing about a service configuration, as exemplified by the fact that the `ghostunnel` modular service is nominally importable on any system but [completely broken on anything but systemd](https://github.com/NixOS/nixpkgs/blob/5705e031258ae76b66cbdae2ad7656727db2a5d1/pkgs/by-name/gh/ghostunnel/service.nix#L206-L237). Addressing this at the root would approach my proposal of giving services nothing by default and requiring their environments to be passed in fully – which, yes, is something we don’t yet have, and that would be useless to specify real‐world services before implementing more abstractions than modular services currently have, but there’s a reason I talked about that model specifically: if you want to incrementally make service portability work while maintaining any kind of true abstraction capability and avoid handing huge security or correctness footguns to users, you need to start from scratch and build up from there, rather than providing the entire ambient system by default and then unportably restricting or extending it.

It’s difficult, for sure, especially when covering multiple OSes. That’s why I suggested that portability and code reuse for configuration of services through Nix is likely best pursued through other means like abstracting our configuration generation, rather than at the level of service definitions themselves.

> to respond to some of the comments made by [@emilazy](https://github.com/emilazy) here:
> 
> > trying to make service management portable is the wrong layer, and that what would allow a lot of practical deduplication between NixOS, Home Manager, nix-darwin is just focusing on the other end and decoupling configuration generation by itself. That code usually is very similar between platforms and unnecessarily duplicated between projects. Since I believe platform‐specific glue in modules is inevitable, focusing on the part that doesn’t touch on OS‐specific abstractions would have the biggest returns for portability and shared logic without requiring a novel abstraction layer.
>
> this sounds like [#509595](https://github.com/NixOS/nixpkgs/pull/509595). it indeed seems like the lower-hanging fruit.

I think that’s not quite what I mean – it’s a helper for command‐line flags in modular services, which are indeed a kind of service configuration we generate, but it’s still tying the configuration generation to the service moule, rather than providing an interface for configuring the parts that aren’t hooking a service up, to generate configuration files to be consumed across NixOS, Home Manager, nix-darwin, etc., and leaving the service management and other OS‐specific glue to those projects. That’s a large amount of domain knowledge locked up in NixOS modules that would be considerably easier to factor out in a portable way and get reused; the trade‐offs around portability are much closer to those we already have for packages, rather than the significant new ones introduced by modular services.

> > It was my understanding that the intention was to add more abstraction rather than less, though. In that case, the problems of the existing leaky abstraction would be accentuated
> 
> i wouldn't deny this challenge, and may not know about the particulars there - but as long as added some info can be meaningfully used for a given system, i think that could make for added value (where bespoke service modules were otherwise missing), even if other bits may need to be handled for it per service still.

(Hopefully the above helped elaborate on the fundamental design challenges I see here.)

> > upstream service definitions
> 
> i agree use of these seems nicer, where available for a given system (i imagine this may help darwin more than finix, for one). i would presume the main use-case of modular services to be for services where these have not been available to handle system compatibility for us already - but those cases will realistically both exist, so i would see these as not mutually exclusive.

FWIW, of the four upstream modular services, two of them (`kls-utils` and `php`) have upstream systemd `.service` files, so I believe the tension I mentioned is already here from a NixOS perspective.

> > I personally believe that it’s unlikely that modular services in their current form will be very useful [...]
> 
> right - the interface so far is very limited. i think the best way to meaningfully iterate on that interface tho is to gradually get a sense of its pain points for the purpose of consuming such services from different systems, so we could improve it - which implies having different systems able to make use of the info they offer in the first place.

To be clear, by “current form” I mean the underlying design as it stands – starting with an argv that feeds into a “bare” unabstracted service configuration and that layers system‐specific configuration on top using “fail‐open” case analysis – rather than simply a matter of missing functionality. I believe the issues around settings that are load‐bearing for correct functioning or security of a service, but that cannot reasonably be made portable, are things that can’t be fixed with incremental additions.

> > unless by bringing NixOS services down to a lowest common denominator, which I don’t think would be a good thing.
> 
> i think the reason i don't so much fear this is that there is no inherent requirement to add any specific bits we don't like. i think we can in fact add what we do like, while still handling by system what's better done that way.

The lowest common denominator I mean is NixOS services being unable to make full use of systemd as they currently do: in the example above, if making `DynamicUser=`, `StateDirectory=`, systemd‐style socket activation, etc. work on launchd isn’t viable, then either most services consumed in NixOS – and certainly the most idiomatic and secure ones – will be unportable and under non‐systemd service managers will either yield a silently insecure or broken configuration at runtime or else just flag an error and refuse to work, or we’ll make NixOS services work in an attempt to experimentally serve out‐of‐tree projects despite, as far as I can speak as a somewhat absentee maintainer as one of them, my scepticism that they’ll actually reap meaningful rewards from the current approach.
