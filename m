From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fallout-ce, fallout2-ce: move to by-name and modernize, add maintainer
Date: Fri, 03 Oct 2025 17:45:41 +0000
Message-ID: <448244.rc2402800804@nixpkgs.nixlore.dev>
In-Reply-To: <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
References: <448244@nixpkgs.nixlore.dev> <448244.patch.352edc67de2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448244#discussion_r2402800804
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    hash = "sha256-ZiBoF3SL00sN0QrD3fkWG9SAknumOvzRB1oQJff6ITA=";
> +  };
> +
> +  patches = [
> +    # Fix case-sensitive filesystems issue when save/load games
> +    (fetchpatch2 {
> +      url = "https://github.com/alexbatalov/fallout1-ce/commit/aa3c5c1e3e3f9642d536406b2d8d6b362c9e402f.patch";
> +      sha256 = "sha256-quFRbKMS2pNDCNTWc1ZoB3jnB5qzw0b+2OeJUi8IPBc=";

This patch is fetching the PR commit, it should reference the commit from `main`: https://github.com/alexbatalov/fallout1-ce/commit/fbd25f00e9ccfb5391e394272d536206bb86678b.
```suggestion
      url = "https://github.com/alexbatalov/fallout1-ce/commit/fbd25f00e9ccfb5391e394272d536206bb86678b.patch?full_index=1";
      sha256 = "sha256-MylI1DZwaANuScyRJ7fXch3aym8n6BDRhccAXAyvU70=";
```
