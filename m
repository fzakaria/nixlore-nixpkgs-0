From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_3: 3.21.1 -> 3.24.0
Date: Mon, 22 Jun 2026 10:56:41 +0000
Message-ID: <525323.c4767536421@nixpkgs.nixlore.dev>
In-Reply-To: <525323@nixpkgs.nixlore.dev>
References: <525323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525323#issuecomment-4767536421
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have a suggestion on how to achieve this in practice?

I would imagine something like this:
1. Rename current top-level `dune` to ` dune_3_21`, including everywhere it is being used.
2. Add new top-level `dune` that builds version 3.24.0.
3. Notify all maintainers of packages affected by change in step 1. and ask them to update packages. Each package can update to newer dune in its own separate PR.
4. (Optional) At some point in the future (6 months, a year?) we deprecate `dune_3_21`. If some packages were to still use it, we should assume they're not maintained. We should either remove them from nixpkgs or mark them as broken.

Steps 1. and 2. could be made in one PR, or two separate ones? Not sure.

Possibly we might also update dune to 3.23.0 before step 1., as this requires fixing only one package, but I don't think that's worth additional work.
