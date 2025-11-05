From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: mitigate the change of pname/version special value
Date: Wed, 05 Nov 2025 22:26:00 +0000
Message-ID: <458150.c3493843249@nixpkgs.nixlore.dev>
In-Reply-To: <458150@nixpkgs.nixlore.dev>
References: <458150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458150#issuecomment-3493843249
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can you cite an out-of-tree user that was broken?
> 
> Issue [oxalica/rust-overlay#239](https://github.com/oxalica/rust-overlay/issues/239) reports the breakage, and PR [oxalica/rust-overlay#241](https://github.com/oxalica/rust-overlay/pull/241) fixes/works around it.

In this case, an if-else or `lib.optionalAttrs` would be enough or even more elegant. ~Still, if the condition is from `finalAttrs`, dynamically decide whether to pass `name` would result in infinite recursion, and it would be important to know the default value.~

Oh wait, `fetchurl` didn't support `finalAttrs` before #455994, so every such cases should be able to work around with conditional pass of name-related attributes if we don't backport commit 1ec0227cc062 in PR #455994. On the other hand, having this compatibility layer will allow us to backport `finalAttrs` support with at least one consistent default name (`null`).
