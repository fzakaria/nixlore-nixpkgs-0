From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Wed, 13 Sep 2023 12:01:44 +0000
Message-ID: <249092.c1717492967@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-1717492967
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth I like that idea!

I'm wondering though what the exact semantic difference would be between `globalPackages` and `systemPackages`. Like, aren't we just working around the current limitation of `systemPackages` being a list? And wouldn't the ideal scenario be that `systemPackages` itself is an attribute set? In that case we wouldn't need to introduce a separate set of `globalPackages`.

Of course, this is a much bigger change, but it may actually be possible without breaking backwards compat. We could for instance use `types.coercedTo` to still accept lists but convert them to attribute sets using the drv name as the key (I think in the discussions around RFC140 it was said that it was desirable to have drv names equal attribute names, making them unique, not sure if this is currently the case).

The number of usage sites of `systemPackages` is quite limited, so this would be pretty feasible to implement.

What are your thoughts on this?
