From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] turingplus: init at 6.2.1, opentxl: init at 11.3.7
Date: Wed, 21 Jan 2026 22:45:31 +0000
Message-ID: <446211.rc2714616162@nixpkgs.nixlore.dev>
In-Reply-To: <446211.rc2710640182@nixpkgs.nixlore.dev>
References: <446211@nixpkgs.nixlore.dev> <446211.rc2710640182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446211#discussion_r2714616162
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opentxl/package.nix b/pkgs/by-name/op/opentxl/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    make csrc
> +    cd csrc
> +    make CC=$CC LD=$CC

I've improved this for now by making the `preBuild` phase run `make csrc` as well as set `makeFlagsArray`, so the `buildPhase` no longer needs to be overridden.
