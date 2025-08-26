From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] ghc: 9.8.4 -> 9.10.3; Stackage LTS: 23.27 -> 24.9
Date: Tue, 26 Aug 2025 16:11:23 +0000
Message-ID: <429810.c3224849043@nixpkgs.nixlore.dev>
In-Reply-To: <429810@nixpkgs.nixlore.dev>
References: <429810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429810#issuecomment-3224849043
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Haskell Team Meeting Minutes

I had a nice call with @wolfgangwalther about onboarding him into the Haskell team rotation and various other topics.

This summary is primarily for @sternenseemann, but also public for anyone else. If you dear reader want to help with Haskell packaging in nixpkgs don’t hesitate to reach out. (e.g. via #haskell:nixos.org on matrix or here or via mail). (Warning: Steps in this summary go from very actionable to very head in the clouds.)

* **Onboarding:** Starting from next week @wolfgangwalther will be part of our biweekly rotation of opening, shepherding and merging these PRs. We want to get this rotation in working shape again especially to unburden sterni. We plan to do an explicit handover here in the PR. So that we don’t forget who is on watch and also ideally give a quick summary of the current state. Currently it’s technically my turn so I will try to improve on the current state of the branch and do the handover to wolfgang on Sunday.
* **Merge target:** To facilitate this we discussed #427145, because the current workflow makes the merging process much more complicated and we would prefer a more maintainer friendly solution. We floated the idea of having a short lived haskell-updates-next branch similar to staging-next. This will need more discussion, also with other nixpkgs maintainers..
* **Removed packages:** To get the size of hackage-packages.nix more manageable we suggest a two stage system. The current broken.yaml is stage one. Packages in broken.yaml which have not had activity on hackage in the last 5 years AND are not needed by any active package get moved from broken.yaml to removed.yaml and we don’t generate a derivation for them. Exact implementation and criteria are open for discussion, but we think this is a relatively easy win.
* **Haskell packages by name**: A possible next step would be to convert hackage-packages.nix similarly to the top-level `/by-name`. We should evaluate this.
* **stackage-nightly**: We discussed introducing a second overlay to use stackage LTS for all older GHCs and stackage nightly for all newer GHCs. This would require a bit more logic and a second/third override file but could ideally ease the burden of major version bumps and could help us to be a better breakage canary for the ecosystem. (okay, that’s a euphemism for pain. :laughing:). Further we were thinking about generating a dashboard from nixpkgs data which would facilitate this canary function at some point we could even over hackage maintainers a subscription function because we might be better suited than anyone else in the ecosystem to tell them the state of their package.
* **component builds**: With the size of hackage-packages.nix managed we can think about improving cabal2nix derivations to support more cabal logic in the derivation. Additionally we brainstormed about splitting tests and version bound checks in passthru test phases in a way that they are still required to pass for the final package but we can still build dependency chains on hydra without them. This would massively increase the surface of problems we can see at the same time and facilitate the usefulness of the above mentioned dashboard.
