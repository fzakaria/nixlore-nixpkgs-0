From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] darwin: migrate source releases from `apple-sdk` to `darwin`
Date: Sat, 11 Apr 2026 21:49:44 +0000
Message-ID: <508474.rc3068642445@nixpkgs.nixlore.dev>
In-Reply-To: <508474.rc3068207022@nixpkgs.nixlore.dev>
References: <508474@nixpkgs.nixlore.dev> <508474.rc3068207022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508474#discussion_r3068642445
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh b/pkgs/os-specific/darwin/sourceRelease/update-source-releases.sh
> @@ -23,19 +23,77 @@ trap 'rm -rf -- "$workdir"' EXIT
> [...]
> -)
> -
> -readarray -t packages < <(
> -    for file in "$pkgdir"/*; do
> -        pkg=$(basename "$file" ".nix")
> -        test ! "${ignoredPackages[$pkg]-}" && echo "$pkg"
> -    done
> +declare -a packages=(

The list is the subset from the SDK. We could include more (or less) I suppose (or less), but I don’t want to spend a lot of time on changing an interface that has been working.
