From: "whitequark" <whitequark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glasgow: 0-unstable-2025-12-22 -> 0-unstable-2025-07-25
Date: Mon, 10 Aug 2026 13:35:05 +0000
Message-ID: <542722.c5241020281@nixpkgs.nixlore.dev>
In-Reply-To: <542722@nixpkgs.nixlore.dev>
References: <542722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542722#issuecomment-5241020281
X-GitHub-Login: whitequark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, considering the parsing code was created mostly for packaging with Nix, and I'm one of the two people maintaining this in nixpkgs, I would have appreciated to be asked for feedback before it becomes a fact.

I was under impression that I've done my due diligence and that there's more consensus among skilled practitioners than there seemingly is. I do not find this response to my sincere attempt to improve life for Nix users constructive and it makes me question whether trying to do this in nixpkgs is worth it.

> Potentially shipping more versions of nextpnr and other third-party packages in nixpkgs 'just' because they're required by glasgow is a big ask. 

The upstream has since shipped a 0.11 release that fixes this particular problem. Also, the version requirement is a minimum one so I don't see why shipping more than one version would be necessary.

> I'm not comfortable maintaining this in addition to glasgow. Also, nixpkgs policy is to try to minimize the number of versions, and use "system dependencies" rather than "vendored ones".

That was one of the two options. The other option is that (in a hypothetical where either a release or an unstable version bump did not happen) revD would be inaccessible to nixpkgs users.

> What about tagging releases in glasgow whenever something is working and properly released in third-party tools as well?

Glasgow is developed strictly on a rolling release basis. We do not plan to offer tagged or branched releases to anyone who is not a customer with a paid support contract, as the cost of supporting them is unjustifiable for a project with this scope otherwise. This was one of the types of friction I expected might become a problem later on, and it has indeed become a problem today. We do not even offer versioned downloads for the Windows MSI packages for the same reasons.

> I assume other distros would have the same issues / policies regarding "one version of a package" and "using untagged revs".

As far as I know, NixOS and NetBSD are the only two major distributions which package Glasgow. The latter offers a really ancient version (2024.08, about two years old). This is doing end users a disservice. In general, I would prefer it if distributions did not package it at all if they can't keep it reasonably up to date (like NetBSD above), but NixOS is an exception due to the unique runtime model which makes installing with pip really painful.

> For bleeding-edge users who want to use the latest hardware/fixes, you could maintain a packaging expression downstream including vendored YoWASP tools (or a pinned nixpkgs with the patches applied on top, whatever makes more sense)?

We could, but what is the point of having it in nixpkgs in that case? If we provide a first-party Nix derivation and are responsible for all of the associated support workload, there's no reason to recommend anything other than the first-party installation method to Nix users.
