From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 08 Dec 2025 16:33:54 +0000
Message-ID: <432529.c3627897593@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3627897593
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still grasping at straws a bit here, but if the design is stuck in a local optimum with the dual linking, maybe it's worth exploring potential larger changes to the design?

Maybe the contract instances could be more prominent, reifying them as **`contracts.<type>.instances.<name>`**, and then either users (`configuration.nix`) or perhaps even services could create entries in there.
It may be possible to then let consumers create contract instances, and have a provider service automatically read and fill all of them (or according to some filter, etc).

"Writing to all instances" is a recipe for infinite recursion if you try with `config.instances = mapAttrs ... ...;`, but you could set up option merging to affect all instances instead, or, nicer, a `deferredModule` like `contracts.<type>.allInstancesModule` that's always imported by the `instances.<name>` submodule.
A provider can then use that `allInstancesModule` to do its thing inside each contract, filling out the `output` based on `name` and `input`. Maybe do all of that in a big `mkIf` if you want to control which provider gets which contract (in case you have multiple).

Then, somewhat separately, the provider service can generate its own configurations off of the actual instance values.

Since that approach largely automates the provider part from a user perspective, that seems like it might get rid of the dual link problem, but I can't really tell if I've overlooked something else at this point.
