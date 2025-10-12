From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] intel-oneapi.{base,hpc}: init at 2025.2.1.44
Date: Sun, 12 Oct 2025 02:53:42 +0000
Message-ID: <448561.rc2423301273@nixpkgs.nixlore.dev>
In-Reply-To: <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
References: <448561@nixpkgs.nixlore.dev> <448561.patch.6f80e9070507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448561#discussion_r2423301273
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/intel-oneapi/package.nix b/pkgs/by-name/in/intel-oneapi/package.nix
> @@ -0,0 +1,179 @@
> [...]
> +          map (
> +            comp:
> +            if comp == "all" || comp == "default" then
> +              lib.concatLists (builtins.attrValues depsByComponent)
> +            else
> +              depsByComponent.${shortName comp} or [ ]
> +          ) components
> +        );

> [!NOTE]
> This is a non-blocking review comment.

Use `concatMap`
