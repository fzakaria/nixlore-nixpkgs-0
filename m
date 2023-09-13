From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer/tools: refactor to allow overriding installer tools.
Date: Wed, 13 Sep 2023 12:18:40 +0000
Message-ID: <249092.c1717517494@nixpkgs.nixlore.dev>
In-Reply-To: <249092@nixpkgs.nixlore.dev>
References: <249092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249092#issuecomment-1717517494
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`coercedTo` instead of a an additional option seems like a better alternative. :+1:

We'd have to generate the attribute name from the drv name or package name, which is usually fine. I don't like that an overlay could affect the set of attribute names, and therefore make overridability a bit less predictable, but it's probably not a big deal.




> The number of usage sites of `systemPackages` is quite limited, so this would be pretty feasible to implement.

They're in everyone's config though, and I don't feel like we should force people to change their configs in this case.


cc @infinisil who also wants to get rid of lists
