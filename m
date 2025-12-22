From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 22 Dec 2025 07:49:16 +0000
Message-ID: <432529.c3680888653@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3680888653
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i think the module system, while inducing some learning curve, may offer some advantages w.r.t. overriding (mkForce) / extending things, so that could be one consideration here

Although I agree with you in principle, I don’t know how much we would need to extend an existing contract. Because this difference is just to generate a contract, after that step it’s back in the module system anyway.

> the selfhostblocks implementation currently i think does a bit more juggling to explicitly put in overriding of default values, specifically. with the module system i think overriding/extending could essentially come for free.

There are two different aspects here. For default value specifically, it’s because I use values coming from `config.` as part of the default value. I that would be needed everywhere.

Concerning needing to thread the `defaultValue` and `defaultValueText` options, oh yes that was painful to write. That being said, maybe I overlooked something when I wrote this so it could maybe be improved. Something else to note is I needed to do this to make the documentation generation happy. I mean it’s working there while not here so maybe in this PR’s implementation we’ll notice we need more code to handle it too.

> let's say our consumer has specified only the owner, satisfying the plain form.
could we make that work?

Without actually testing it I’d say yes. We should just need to make the provider a freeform submodule which ignores extraneous arguments.

> conversely, if the provider wanted at least the enhanced form, could we get our contracts to reject this

Similarly without testing, if the provider requests the extended form, the module system would error out saying an option was not defined. It wouldn’t be a great error message though.

(btw I’m working on rebasing this PR then on the PR to use the system from SHB, to compare apples to apples)
