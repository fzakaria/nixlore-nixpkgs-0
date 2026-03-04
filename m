From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modular services tracking
Date: Wed, 04 Mar 2026 14:48:07 +0000
Message-ID: <428084.c3998020702@nixpkgs.nixlore.dev>
In-Reply-To: <428084@nixpkgs.nixlore.dev>
References: <428084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428084#issuecomment-3998020702
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't get how we can say both "case analysis is bad" and "leak abstractions over widely different things bad". Like, which is it? Most of the argument above is against "leak abstractions over widely different things bad", and I agree actually, but modular services *does not do that*. Instead it goes with the "case analysis" approach (`argv` is hardly an abstraction) which is much less discussed above.

> Insofar as extensive “case analysis” on the service manager is required to achieve portability, then I think the guidelines in the [platform support tiers](https://github.com/NixOS/rfcs/blob/master/rfcs/0046-platform-support-tiers.md#support-tiers) RFC are indicative about to what degree we should expect Nixpkgs maintainers to be happy with carrying such logic, especially for platforms with no official support like FreeBSD, and in any case at that point we have failed to achieve meaningful portability and reduced maintenance burden of service management code; we’ve only moved it further away from the projects it needs to keep in sync with.

This also feels circular to me. The point of upstreaming parts of these other projects is not so half of it can live upstream, and half of it can live downstream, but that the *whole thing* can go upstream. Then, we're not moving anything further away from anything. Platforms can march higher up through the support tiers too, as more stuff works upstream.

Using low tiers to prevent things outright was never the point of that RFC --- the point is to to allow CI to move forward and not allow abandoned side project to stall everyone else. But it's going too far assume that everything that is not Tier 1 today is and must forever remain an abandoned side project. Projects must have at least a *chance* to prove themselves. If they fail *then* we can rip it all back out again, sure, no problem.

> I believe it makes a sense to step back and consider how we think about portability in general. [...] doesn’t apply to services, which somewhat definitionally need to interact with the rest of the system in various complex ways. The second is something many upstreams already do for service management – but writing our own bespoke service definitions against an interface nobody else uses preempts our ability to make use of that work. There has been some movement in NixOS in the direction of reusing upstream unit files whenever possible with systemd.packages and only overriding the minimum necessary; going down the service portability route in this manner would regress on that front.

The case analysis approach is perfectly compatible with this. Upstream provides a systemd unit file and some other init's thing, we use them both.

------

Finally all this ignores that even if the service management side is completely different, the program *configuration* stuff is the same, and despite the trend towards more freeform JSON etc. many NixOS modules still contain lots of configuration code. That stuff is completely reusable and we stand to gain a lot by tying to ruse it.

The fact of the matter is that NixOS use of modules is a bad dead-end architecture, and we need to fix it. I could also bring up Spectrum and the fact that it doesn't think any of NixOS can be reused is another problem. Even as NixOS remains a huge upgrade over traditional distros, the fact remains that "how to deploy things?" is an area is that is changing a lot in recent years, that needs better answers (and better OS primitives, I might digress), and there is plenty of innovation done in this space, so kubernetes or flatpak slop or whatever doesn't end up eating our lunch. We have to clear out the fundamental tech debt here to foster shared-community experimentation, and not relegate everything to side projects that struggle to keep up with Nixpkgs.

Finally, I'll add with the new Hydra changes about to get deployed, we should be in a golden age for more platforms and things, as we can finally spin up a lot more builders without hitting Hydra scaling limits.
