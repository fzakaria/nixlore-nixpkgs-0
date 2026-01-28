From: "kmein" <kmein@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Wed, 28 Jan 2026 09:59:17 +0000
Message-ID: <478109.rc2735835692@nixpkgs.nixlore.dev>
In-Reply-To: <478109.rc2720816875@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.rc2720816875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2735835692
X-GitHub-Login: kmein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing/network.nix b/nixos/lib/testing/network.nix
> @@ -20,22 +24,22 @@ let
> [...]
> +  nodesAndContainers =
> +    let
> +      nodeNames = lib.attrNames nodes;
> +      containerNames = lib.attrNames containers;
> +      conflictingNames = lib.intersectLists nodeNames containerNames;
> +      message = "`nodes` and `containers` must have unique names. Conflicting names: ${lib.concatStringsSep " " conflictingNames}";
> +    in
> +    lib.throwIfNot (builtins.length conflictingNames == 0) message (nodes // containers);

I went ahead and added an `allMachines` option which does the checking.

As for the `range 1 254`, I did not look further into why it was like that. My guess would be that this avoids a host ending up with an IP ending in .255 that looks like a broadcast address?

The logic was added way back in 27a8e656bc2a99a0451f0c84481083498e779817.
