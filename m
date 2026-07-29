From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vortex: init at 2.4.0
Date: Wed, 29 Jul 2026 00:05:47 +0000
Message-ID: <491344.rc3670029807@nixpkgs.nixlore.dev>
In-Reply-To: <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
References: <491344@nixpkgs.nixlore.dev> <491344.patch.9b8eb7a6e6d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491344#discussion_r3670029807
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vortex/package.nix b/pkgs/by-name/vo/vortex/package.nix
> @@ -0,0 +1,434 @@
> [...]
> +      --replace-fail \
> +        '"platforms": ["windows_amd64", "linux_amd64"]' \
> +        '"platforms": ["linux_amd64"]'
> +
> +    mkdir -p src/main/build/duckdb-extensions/v1.5.1/linux_amd64
> +    gzip -dc ${levelPivot} > src/main/build/duckdb-extensions/v1.5.1/linux_amd64/level_pivot.duckdb_extension
> +
> +    # This is equivalent to upstream's small, network-built .NET version probe.

I wonder if this comment would be more valuable if it were next to `dotnetProbe`'s definition? Personally, I wondered what the script was for and had to grep for its usage.

Maybe have a brief "replace network-based probe" comment here in the substitution, and a more detailed explanation at the let-binding where `dotnetProbe` is defined?
