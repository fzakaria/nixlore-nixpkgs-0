From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweet-nova: fix version, use finalAttrs
Date: Wed, 29 Jul 2026 14:42:19 +0000
Message-ID: <546502.rc3675337396@nixpkgs.nixlore.dev>
In-Reply-To: <546502.rc3671733166@nixpkgs.nixlore.dev>
References: <546502@nixpkgs.nixlore.dev> <546502.rc3671733166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546502#discussion_r3675337396
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/sweet-nova/package.nix b/pkgs/by-name/sw/sweet-nova/package.nix
> @@ -5,14 +5,14 @@
> [...]
> +  version = "6.0";
>  
>    src = fetchFromGitHub {
>      owner = "EliverLara";
>      repo = "Sweet";
> -    rev = "6e82150d7c3bb1e30ed9bd64de4d2ddd8e113205";
> +    rev = "v${finalAttrs.version}";
>      hash = "sha256-vy4SO1j4y/cUmbQJNqW1/EPJljEtaRrigYIg4yMKXr4=";

I think that when I built this, it was just pulling the cached source from [cache.nixos.org](https://cache.nixos.org).  It actually doesn't build when it pulls v6.0 because the KDE theme (which is what this package is for) exists as its own branch (`nova`) that is actively maintained.  It looks like it diverged  from the master branch a long time ago ([comparison](https://github.com/EliverLara/Sweet/compare/nova...master)).  Actually, it looks like it diverged before the first versioned tag in 2019.  I'm gonna just give it the 0 prefix to solve the version issue, but I'm not sure how this really *should* be treated.  I'll keep `finalAttrs`, though.
