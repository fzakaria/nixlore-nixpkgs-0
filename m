From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode, opencode-desktop: 1.19.0 -> 2.0.32
Date: Mon, 12 Oct 2026 09:17:51 +0000
Message-ID: <569770.rc4246401924@nixpkgs.nixlore.dev>
In-Reply-To: <569770.r5488519608@nixpkgs.nixlore.dev>
References: <569770@nixpkgs.nixlore.dev> <569770.r5488519608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4246401924
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode2/package.nix b/pkgs/by-name/op/opencode2/package.nix
> @@ -0,0 +1,239 @@
> [...]
> +
> +      buildPhase = ''
> +        runHook preBuild
> +
> +        export BUN_INSTALL_CACHE_DIR=$(mktemp -d)
> +        bun install \
> +          --cpu="${bunCpu}" \
> +          --os="${bunOs}" \

Can you just install all the CPUs and OSes? as pointed out here: https://github.com/NixOS/nixpkgs/pull/569770#discussion_r4188951184.

I'm not sure about getting the hash from https://github.com/anomalyco/opencode/blob/v2.0.27/nix/hashes.json. @GaetanLepage is this common practice or something to avoid?
