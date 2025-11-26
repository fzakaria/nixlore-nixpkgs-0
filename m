From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Wed, 26 Nov 2025 04:34:43 +0000
Message-ID: <462164.rc2563027509@nixpkgs.nixlore.dev>
In-Reply-To: <462164.rc2557083664@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev> <462164.rc2557083664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#discussion_r2563027509
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
> @@ -22,37 +24,38 @@
> [...]
> -      preferLocalBuild = true;
> -
> -      meta = with lib; {
> +      executable = true;
> +      destination = "/bin/nix-prefetch-${tool}";
> +      text =
> +        # nix-hash + nix-store on system PATH to avoid cyclic dependencies
> +        # sh

There already was a comment lower down discussion this.
