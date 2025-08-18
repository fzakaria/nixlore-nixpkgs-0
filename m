From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zero-cache: init
Date: Mon, 18 Aug 2025 02:35:54 +0000
Message-ID: <433873.rc2281172232@nixpkgs.nixlore.dev>
In-Reply-To: <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
References: <433873@nixpkgs.nixlore.dev> <433873.patch.23e807a074d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433873#discussion_r2281172232
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/zero-cache.nix b/nixos/modules/services/databases/zero-cache.nix
> @@ -0,0 +1,81 @@
> [...]
> +  };
> +
> +  zero-cache = pkgs.stdenv.mkDerivation rec {
> +    name = "zero-cache";
> +    src = pkgs.fetchFromGitHub {
> +      owner = "rocicorp";
> +      repo = "mono";
> +      rev = "zero/v0.23.2025081401";

```suggestion
      tag = "zero/v${finalAttrs.version}";
```

There is a chance that upstream will name a tag with the same name as a `git` HEAD, which can cause issues with this fetcher's fixed output derivation if upstream pushes to that branch. Since we want the tags, which are usually less prone to change, we can use the `tag` attribute that automatically prefixes the value with `refs/tags`, preventing the fetcher from fetching anything that's not a tag.

We also interpolate the `version` here instead of hardcoding it, which makes updates easier.
