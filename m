From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 22 Dec 2025 12:35:55 +0000
Message-ID: <432529.c3681932620@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3681932620
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (btw I’m working on rebasing this PR then on the PR to use the system from SHB, to compare apples to apples)

if we can get branches side by side for such a comparison, that sounds great :v:

> Without actually testing it I’d say yes. We should just need to make the provider a freeform submodule which ignores extraneous arguments.
> Similarly without testing, if the provider requests the extended form, the module system would error out saying an option was not defined.

cool, that's sounding somewhat future-proof.

> the `defaultValue` and `defaultValueText` options [...] I needed to do this to make the documentation generation happy

hm interesting. the default values feel a bit awkward for me still, in the sense it would sound like they'd affect the meaning (setting defaults if we wanted for an option to be mandatory)? i feel like i'm misunderstanding, not quite sure what to think there still.

maybe the core of my confusion is: if nixpkgs has had option documentation at nixos-search, does code for documenting contracts look different from nixpkgs' modules, and if so, do we know what would cause such difference in documentation demand there, if not use of a distinct documentation library?

> For default value specifically, it’s because I use values coming from `config.` as part of the default value.

right, that makes sense.
so it's feeling like much of the boiler plate is coming from injecting `default` and `defaultText` fields, tho these may be needed for different reasons.
in that case, i'd wonder if there could perhaps be a more generic way of tackling that, maybe traversing submodules to reconstruct them with the desired attributes set.

(i think with config we also have the `priority` stuff for merging, tho i'm not sure that helps in our case of option defaults.)
