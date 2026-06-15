From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Mon, 15 Jun 2026 15:45:42 +0000
Message-ID: <520174.rc3414753498@nixpkgs.nixlore.dev>
In-Reply-To: <520174.patch.38816ea2a397@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.patch.38816ea2a397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3414753498
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -24,7 +27,33 @@ let
> [...]
> +        # on attrsets too, since it may let us avoid recursing
> +        lhs == rhs || isAttrs lhs && matchAttrs lhs rhs
> +      )
> +    ) (attrNames pattern);
> +
> +  removeAssertions = flip removeAttrs [ "assertions" ];
> +  abis = mapAttrs (
> +    _: abi: if abi ? assertions then removeAssertions abi else abi

Q: is there an actual performance improvement for checking `?assertions` before `removeAttrs ["assertions"]`?

Semantically, they're the same and look like the same number of primops[^1]. You'd like to think nix can also optimize for a no-op `removeAttrs` not allocating any new memory, too.

[^1]: well, the `?` check is actually an _additional_ primop in the "is present" case
