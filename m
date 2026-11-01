From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] (Draft) NixOS vars
Date: Sun, 01 Nov 2026 22:20:15 +0000
Message-ID: <547171.c6564734274@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171#issuecomment-6564734274
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It is true that changing something in a "shared" secret's declaration can lead to the configurations of other machines potentially changing as well.

This is exactly the problem. You have to evaluate all machines, which can take several minutes. Depending how many machines you have, cost scaling linearly if you have more nixos configurations in lets say a flake.

I'd like to see examples how setups with more than one machine work.
Use cases that involve at least two machines are very common; Cross machine dependency edges are everywhere in the real world. In clan we also postponed it, then somebody proposed a `shared: true` workaround. Up to these days we where not able to resolve this. It costs users time, compute and causes weird bugs. Once this PR lands in nixpkgs refactoring will be much harder than in clan. That's why I advocate to run at least some small experiments to get some architecture right that scales beyond one machine, and can express dependency edges more freely without the mentioned linear performance penalty.

>  Is the issue that there's no way to do it incrementally?

The issue is performance, but also incremental deployments. If you have many machines you cannot expect all of them to evaluate or update at the same time.

I'd also like to use `vars` without NixOS. For devShells, containers, and so on. I think tight coupling to this beeing a NixOS module is a mistake.
