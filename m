From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/modular-services: split system-specific config out of `pkgs.<pkg>.services.<service>`
Date: Sun, 12 Jul 2026 07:35:48 +0000
Message-ID: <540863.c4950394116@nixpkgs.nixlore.dev>
In-Reply-To: <540863@nixpkgs.nixlore.dev>
References: <540863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540863#issuecomment-4950394116
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260712073548.oca3brip1jbU0d0zRoyX7TibS7LUkSj9iZ1F4Wr1lZg@z>

@zimward: thanks for your question!

i think this comes down to what modular services _are_. if one were to consider them 'like nixos services, but imported explicitly', then i understand the confusion.

i however (and i think @aanderse as well) instead see them as an environment-agnostic common denominator describing a service - a definition under which _actually making them run_ is something else entirely - altho i think we had yet to really pick vocabulary facilitating this distinction between the raw vs environment-polished modular services.

now, where that distinction becomes relevant is their whole portability aspect, which i think was kind of their point (at least vis-a-vis nixos services). not all downstream environments consuming modular services would have the privilege to be in the upstream list of conditionals, and if we take a step back, we would also expect the list of conditionals to just grow over time. at some point, we might then just admit: we should probably establish best practices to document how we expect for these (raw) modular services to be consumed, and the best way to do it would really just be to stop special-casing nixos, as this mostly makes any other environment wonder: how should _i_ consume these services, if not like that?

another problem this solves is the new set of questions surrounding this portability aspect: is modular service X usable in my environment (#545204)? so far we had no answer for that question: one might glean `? systemd` in source code, but that would nevertheless raise the next question: did that already cover the home manager case for nixos? what of home manager on darwin? if my environment had no special block there, was that because it never needed any, or because no-one tested it for that system, while consuming the raw modular service might or might not work out of the box?

the answer implied there seems: we need to start making this distinction, and offer environment-specific discoverability such that a https://search.nixos.org/ could in the future per modular service show you for each environment whether it is supported, unsupported, or simply untested.

that is what this PR solves.
