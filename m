From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/containers: fix default gateway with privateNetwork
Date: Sat, 13 Jun 2026 20:49:52 +0000
Message-ID: <523016.c4699752526@nixpkgs.nixlore.dev>
In-Reply-To: <523016@nixpkgs.nixlore.dev>
References: <523016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523016#issuecomment-4699752526
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Since only the address for the interface is defined and no routes, my container is left without a route to the parent (hostAddress).

Can you give an example to reproduce? I'm not sure I understand.


> This means we either have to not touch eth0 from declarative config at all (leave its setup to the imperative containerInit script)

This is not possible, users need to be able to set the default gateway from the container configuration, which why this PR was done in the first place.

> or make sure to fully describe its setup, not the current half-inbetween situation.

I think this is the best way, but I'm not familiar with NixOS containers. I'm not sure why the setup is done in the containerInit script, probably only because it's so old it predates most of the `networking.interfaces` options.
