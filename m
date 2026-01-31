From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-grfcodec: unstable-2021-03-10 -> 6.2.0, embed & check version
Date: Sat, 31 Jan 2026 00:09:32 +0000
Message-ID: <483479.rc2748515991@nixpkgs.nixlore.dev>
In-Reply-To: <483479.patch.e02b14bdba1e@nixpkgs.nixlore.dev>
References: <483479@nixpkgs.nixlore.dev> <483479.patch.e02b14bdba1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483479#discussion_r2748515991
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openttd-grfcodec/package.nix b/pkgs/by-name/op/openttd-grfcodec/package.nix
> @@ -5,25 +5,39 @@
> [...]
> -    sha256 = "0b4xnnkqc01d3r834lhkq744ymar6c8iyxk51wc4c7hvz0vp9vmy";
> +    tag = finalAttrs.version;
> +    hash = "sha256-bUAxIueItMgzZPh2y+rmJtXVH+dHHrmv2zRyGsMwBD0=";
> +    leaveDotGit = true;
> +    postFetch = ''
> +      # git arguments taken from generate_version.cmake
> +      git_date=$(git -C $out show -s --pretty=%cd --date=short -- ${finalAttrs.version})
> +      echo "${finalAttrs.version};$git_date" > $out/.version

Can you give an example for where the git date is being used?
I see the version being printed by `grfcodec` which can be done in the main derivation rather than modifying the the `src`. If it's not used, maybe we could put the unix 0 time there instead. I don't have a big problem with the current approach, it would just simplify the package.
