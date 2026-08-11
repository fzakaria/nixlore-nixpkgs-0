From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Tue, 11 Aug 2026 19:01:39 +0000
Message-ID: <542722.c5257572258@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5257572258
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Well, considering the parsing code was created mostly for packaging with Nix, and I'm one of the two people maintaining this in nixpkgs, I would have appreciated to be asked for feedback before it becomes a fact.
> 
> I was under impression that I've done my due diligence and that there's more consensus among skilled practitioners than there seemingly is. I do not find this response to my sincere attempt to improve life for Nix users constructive and it makes me question whether trying to do this in nixpkgs is worth it.

There's rarely one way to do things, but as I said, feel free to poke maintainers of the packages in question if something pops up.
 
> > Potentially shipping more versions of nextpnr and other third-party packages in nixpkgs 'just' because they're required by glasgow is a big ask.
> 
> The upstream has since shipped a 0.11 release that fixes this particular problem. Also, the version requirement is a minimum one so I don't see why shipping more than one version would be necessary.

Nice, in that case we won't need a custom version of it, just need to get nextpnr updated to 0.11 in nixpkgs.

> > I'm not comfortable maintaining this in addition to glasgow. Also, nixpkgs policy is to try to minimize the number of versions, and use "system dependencies" rather than "vendored ones".
> 
> That was one of the two options. The other option is that (in a hypothetical where either a release or an unstable version bump did not happen) revD would be inaccessible to nixpkgs users.
> 
> > What about tagging releases in glasgow whenever something is working and properly released in third-party tools as well?
> 
> Glasgow is developed strictly on a rolling release basis. We do not plan to offer tagged or branched releases to anyone who is not a customer with a paid support contract, as the cost of supporting them is unjustifiable for a project with this scope otherwise. This was one of the types of friction I expected might become a problem later on, and it has indeed become a problem today. We do not even offer versioned downloads for the Windows MSI packages for the same reasons.

Of course, how you do your releases is your thing. Let me ask the question differently: since which rev does glasgow need nextpnr > 0.10, so we know up until which rev we can bump before further bumping is blocked until nextpnr is updated? Or are the bugs already present in the code currently in nixpkgs?

> > For bleeding-edge users who want to use the latest hardware/fixes, you could maintain a packaging expression downstream including vendored YoWASP tools (or a pinned nixpkgs with the patches applied on top, whatever makes more sense)?
> 
> We could, but what is the point of having it in nixpkgs in that case? If we provide a first-party Nix derivation and are responsible for all of the associated support workload, there's no reason to recommend anything other than the first-party installation method to Nix users.

Pulling in another repo (and building) vs. being able to use it by simply `nix-shell`'ing it in (modulo udev rules) is one example, discoverability another.

As I said, if the intention is being able to provide bleeding-edge versions for everything, (quote) "fixed *now and for everyone*", downstream distros are rarely the right distribution channels. That's why some other software provides their own package repos etc. Downstream distros usually track releases and bump in a cadence of weeks/months. 

Due to the lack of releases or other signals when a bump should happen, I've only been bumping glasgow sporadically. With nixpkgs, at least everyone with a github account can send PRs to also update whenever it makes sense. It also helps to notice early on if some deps need bumping, or patches needing to trickle upstream.
