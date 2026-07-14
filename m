From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outline: 1.8.1 -> 1.9.1
Date: Tue, 14 Jul 2026 15:23:33 +0000
Message-ID: <541833.rc3580319823@nixpkgs.nixlore.dev>
In-Reply-To: <541833.rc3580281306@nixpkgs.nixlore.dev>
References: <541833@nixpkgs.nixlore.dev> <541833.rc3580281306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541833#discussion_r3580319823
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outline/update.sh b/pkgs/by-name/ou/outline/update.sh
> @@ -0,0 +1,41 @@
> [...]
> +#
> +# package
> +#
> +
> +current_version=$(nix-instantiate --eval --expr "with import ./. {}; ${package}.version" --raw)
> +echo "Current version: ${current_version}"
> +
> +latest_version=$(list-git-tags --url="https://github.com/${owner}/${repo}" | grep -oP '^v\K[0-9.]+$' | sort --version-sort | tail --lines=1)

All of the non-versioned releases in https://github.com/outline/outline/tags seems will be filtered by the grep. Are you sure this is actually a problem?
