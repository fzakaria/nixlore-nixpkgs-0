From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 4.2 -> 4.3
Date: Mon, 31 Aug 2026 02:37:49 +0000
Message-ID: <557973.rc3891354016@nixpkgs.nixlore.dev>
In-Reply-To: <557973.rc3889888597@nixpkgs.nixlore.dev>
References: <557973@nixpkgs.nixlore.dev> <557973.rc3889888597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557973#discussion_r3891354016
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
> @@ -36,41 +34,34 @@ in
> [...]
> +  # x265Version.txt in the git tree lags behind the release tags, which would
> +  # make cmake report a wrong version number for the built binaries
>    src = fetchurl {
> -    url = "https://bitbucket.org/multicoreware/x265_git/downloads/x265_${finalAttrs.version}.tar.gz";
> -    hash = "sha256-QLHqBFPgMJ8OupNODd9TP49ilZZmeeiJTo8cHI1eEhA=";
> +    url = "https://github.com/Multicorewareinc/x265/releases/download/${finalAttrs.version}/x265_${finalAttrs.version}.tar.gz";
> +    hash = "sha256-g8U+TIu7jx4z7VnhCn1iHR14AcqFORDD60HwOLj/sSE=";
>    };

It seems repositorychangeset/releasetagdistance aren't strictly needed when distance=0, but I'm not 100% sure — kept only releasetag + distance=0 as you suggested and dropped changeset.
