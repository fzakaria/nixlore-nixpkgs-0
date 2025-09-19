From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/network-interfaces: IP types for interfaces, gateways, and routes
Date: Fri, 19 Sep 2025 13:29:19 +0000
Message-ID: <440943.c3312209741@nixpkgs.nixlore.dev>
In-Reply-To: <440943@nixpkgs.nixlore.dev>
References: <440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440943#issuecomment-3312209741
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ma27

> I recall `builtins.match` having issues with stack overflows in some cases. While the original issue is closed ([NixOS/nix#2147](https://github.com/NixOS/nix/issues/2147)) people not only report this to still be an issue, but the fix got also reverted.

That's correct, and for good reason unfortunately. Some expressions are dependent on a standard library quirk that's not in boost, is the last I've heard on this topic. Not a great outlook.
Fortunately the stack overflows only happen for large inputs and/or certain regular expressions, so I don't expect any problems here. Also we catch them with a stack protector page.

If problems do occur for large inputs (which is somewhat unlikely that users end up making that particular mistake), then we could add a length restriction to short-circuit before it blows up. I don't think that necessary to do now, in part because I don't know if the expression is actually capable of creating a large stack.
