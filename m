From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cockpit-zfs, fzf-zsh-plugin, jmc2obj, melos: add update script and update
Date: Fri, 20 Mar 2026 23:29:30 +0000
Message-ID: <499297.rc2968379430@nixpkgs.nixlore.dev>
In-Reply-To: <499297.patch.b5dfa4a06185@nixpkgs.nixlore.dev>
References: <499297@nixpkgs.nixlore.dev> <499297.patch.b5dfa4a06185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499297#discussion_r2968379430
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/melos/update.sh b/pkgs/by-name/me/melos/update.sh
> @@ -0,0 +1,82 @@
> [...]
> +fi
> +
> +# Create a temporary directory
> +tmpdir=$(mktemp -d)
> +trap "rm -rf $tmpdir" EXIT
> +
> +echo "Cloning melos repository at version ${latest_release}..." >&2
> +git clone --quiet --depth 1 --branch "$latest_release" https://github.com/invertase/melos.git "$tmpdir/melos"

Would it be faster to download tar.gz package made by GitHub here? Since we're already using curl before anyway.
