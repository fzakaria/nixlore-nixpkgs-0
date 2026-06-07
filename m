From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] antigravity-cli: clean up derivation and updateScript
Date: Sun, 07 Jun 2026 15:38:31 +0000
Message-ID: <527053.rc3369616067@nixpkgs.nixlore.dev>
In-Reply-To: <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
References: <527053@nixpkgs.nixlore.dev> <527053.patch.c8f28011f474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527053#discussion_r3369616067
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/update.sh b/pkgs/by-name/an/antigravity-cli/update.sh
> @@ -1,60 +1,28 @@
> [...]
> -package_file="$script_dir/package.nix"
> -tmpdir="$(mktemp -d)"
> -trap 'rm -rf "$tmpdir"' EXIT
> +baseUrl=https://storage.googleapis.com/antigravity-public/antigravity-cli
>  
> -cd -- "$nixpkgs_root"
> +currentVersion=$(nix-instantiate --eval -E "with import ./. {}; antigravity-cli.version or (lib.getVersion antigravity-cli)" | tr -d '"')
> +latestVersion=$(curl $baseUrl/latest)

```suggestion
readarray -t systems <<< "$(nix-instantiate --eval --raw -E 'with import ./. {}; (builtins.concatStringsSep "\n" (builtins.attrNames antigravity-cli.passthru.sourceData))')"

```
