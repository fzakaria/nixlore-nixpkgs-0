From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Thu, 15 Oct 2026 05:18:47 +0000
Message-ID: <569770.rc4279326121@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5528479445@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5528479445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4279326121
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,249 @@
> [...]
> +
> +      buildPhase = ''
> +        runHook preBuild
> +
> +        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +        bun install \
> +          --cpu="${bunCpu}" \
> +          --os="${bunOs}" \

Could you change that to 


```suggestion
        bun install \
          --cpu="*" \
          --os="*" \
```
