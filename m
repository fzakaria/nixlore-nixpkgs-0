From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] lib.systems: performance improvements
Date: Sun, 14 Jun 2026 16:51:39 +0000
Message-ID: <520174.rc3409894546@nixpkgs.nixlore.dev>
In-Reply-To: <520174.patch.38816ea2a397@nixpkgs.nixlore.dev>
References: <520174@nixpkgs.nixlore.dev> <520174.patch.38816ea2a397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520174#discussion_r3409894546
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -24,7 +27,33 @@ let
>      execFormats
>      ;
>  
> -  abis = mapAttrs (_: abi: removeAttrs abi [ "assertions" ]) lib.systems.parse.abis;
> +  # Copied in from lib.attrsets, but with:
> +  # - the initial isAttrs assertion removed, since this function is only ever

What's the net benefit of thsi change?

While I can see why we're applying naïve optimizations given the state all prod-grade eval implementations are in, copying code with minimal changes for performance gains really seems awkward to me.
