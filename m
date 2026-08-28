From: "idkdontaskm3" <idkdontaskm3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-easy-search: init at 1.0.0
Date: Fri, 28 Aug 2026 02:37:18 +0000
Message-ID: <557152.rc3877496099@nixpkgs.nixlore.dev>
In-Reply-To: <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
References: <557152@nixpkgs.nixlore.dev> <557152.patch.47bf29275f97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557152#discussion_r3877496099
X-GitHub-Login: idkdontaskm3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-easy-search/package.nix b/pkgs/by-name/ni/nix-easy-search/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +buildGoModule rec {
> +  pname = "nix-easy-search";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Sh0rtRound-wq";
> +    repo = "NixEasySearch";
> +    rev = "v${version}";

rev lets github grab the wrong thing somtimes, tag preferred, add finallAttrs. to the line when using finalAttrs
```suggestion
    tag = "v${finalAttrs.version}";
```
