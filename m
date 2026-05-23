From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: defaultGateway as string no longer works
Date: Sat, 23 May 2026 17:04:30 +0000
Message-ID: <507838.c4526020086@nixpkgs.nixlore.dev>
In-Reply-To: <507838@nixpkgs.nixlore.dev>
References: <507838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507838#issuecomment-4526020086
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The main issue with this is that this doesn't work for some cloud providers, where the default gateway is completely unrelated to any interface addresses (see also https://github.com/nix-community/nixos-images/issues/242).

>  It seems to be essentially an accident that the original specification as a string without any extra elaboration worked at all.

Yes, in this case (some interface not configured via `networking.interfaces`) there was a race condition: if the interface was up and configured by the time `network-setup.service` run, the geteway would be set, otherwise it would fail. Now, after I reworked the module, it always fails.

There was a similar issue with `eth0` in NixOS containers, that I just fixed, but in general if an interface is configured outside of NixOS, there's no safe way for the module to set the gateway.

> setting defaultGateway as a string should be prohibited, and the interface key should be required.

I didn't do this because I didn't want to introduce a breaking change, but I agree that it would be better. 

Also, just to be clear, setting `defaultGateway` to a string is equivalent to just setting `defaultGateway.address` with `interface` undefined. I don't remember why this has been allowed, probably for backward compatibility.
