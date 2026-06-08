From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Mon, 08 Jun 2026 02:35:42 +0000
Message-ID: <527053.rc3370572628@nixpkgs.nixlore.dev>
In-Reply-To: <527053.rc3369614811@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.rc3369614811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3370572628
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
> @@ -1,60 +1,28 @@
> [...]
> -nixpkgs_root="$(realpath "$script_dir/../../../..")"
> -package_file="$script_dir/package.nix"
> -tmpdir="$(mktemp -d)"
> -trap 'rm -rf "$tmpdir"' EXIT
> +baseUrl=https://storage.googleapis.com/antigravity-public/antigravity-cli
>  
> -cd -- "$nixpkgs_root"
> +currentVersion=$(nix-instantiate --eval -E "with import ./. {}; antigravity-cli.version or (lib.getVersion antigravity-cli)" | tr -d '"')

Ah nice. TIL.
