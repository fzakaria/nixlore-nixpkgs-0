From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefer-remote-fetch: use override instead of knowledge of build helper internals
Date: Sun, 09 Nov 2025 15:25:05 +0000
Message-ID: <457313.rc2508119674@nixpkgs.nixlore.dev>
In-Reply-To: <457313.patch.331a06ce33ea@nixpkgs.nixlore.dev>
References: <457313@nixpkgs.nixlore.dev> <457313.patch.331a06ce33ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457313#discussion_r2508119674
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/default.nix b/pkgs/build-support/fetchurl/default.nix
> @@ -8,9 +8,13 @@
> [...]
>    hashedMirrors,
> +
> +  # Used in `pkgs/build-support/prefer-remote-fetch/default.nix`
> +  preferLocalBuild ? true,
>  }:
>  
>  let
> +  cpPreferLocalBuild = preferLocalBuild;

This should be consistent with the rest of the PR:

```suggestion
  preferLocalBuildDefault = preferLocalBuild;
```
