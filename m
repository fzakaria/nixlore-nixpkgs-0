From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Thu, 18 Sep 2025 16:09:45 +0000
Message-ID: <440943.c3308339732@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3308339732
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would ask to split the ipv6 checking into networks/default.nix

That makes it useful beyond module-based code and makes it so that we don't get accidental duplication of logic.



> There is already a parse fromString method. [function]

That one looks like it will throw, so it may need a "parse" function.



> I think its valid

Technically yes, but I don't think it's relevant. IPv4/6 don't share much commonality, and the actual subtyping is already realized by unioning the two in `types.ip`. That's perfectly fine.

What you're suggesting in your code though isn't subtyping but a type with a parameter, which is not the same.
I think the current meaning of `ip` is more useful in practice, but if someone does parameterize their code by v4/v6 instead of just accepting both, I suppose we could have `ipv 4` or even just `types.${ipVersion}` as-is.

EDIT: I guess it might simplify a type merging implementation, but also that's a lot to ask for a feature that I don't think will be used
