From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] outline: 1.8.1 -> 1.9.1
Date: Tue, 14 Jul 2026 15:18:36 +0000
Message-ID: <541833.rc3580281306@nixpkgs.nixlore.dev>
In-Reply-To: <541833.patch.450e6f4683ca@nixpkgs.nixlore.dev>
References: <541833@nixpkgs.nixlore.dev> <541833.patch.450e6f4683ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541833#discussion_r3580281306
X-GitHub-Login: xanderio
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

We can't use git tags in this case, as outline regularly tags a "pre release" version. We should base updates on github releases.
