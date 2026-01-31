From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openttd-grfcodec: unstable-2021-03-10 -> 6.2.0, embed & check version
Date: Sat, 31 Jan 2026 00:40:50 +0000
Message-ID: <483479.rc2748586510@nixpkgs.nixlore.dev>
In-Reply-To: <483479.rc2748515991@nixpkgs.nixlore.dev>
References: <483479@nixpkgs.nixlore.dev> <483479.rc2748515991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483479#discussion_r2748586510
X-GitHub-Login: SFrijters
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

Sorry, misclicked and resolved the convo.

The date is shown in the version info of `nforenum`. I wanted to embed the correct version number for sure, and the `.version` CMake machinery wanted a date as well, so I figured: why not.

I did make a mistake though, so if you didn't see it before, that's probably why.
