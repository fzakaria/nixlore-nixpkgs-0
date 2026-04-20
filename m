From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Mon, 20 Apr 2026 16:34:16 +0000
Message-ID: <507728.rc3112213737@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3112213737
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -85,6 +101,71 @@ let
> [...]
> +    store_modules="$1"
> +    modules_dir="''${XDG_CONFIG_HOME:-$HOME/.config}/${lib.toLower binaryName}/${version}/modules"
> +    if [ ! -f "$modules_dir/installed.json" ]; then
> +      mkdir -p "$modules_dir"
> +      for m in ${lib.concatStringsSep " " (lib.attrNames moduleSrcs)}; do
> +        ln -sfn "$store_modules/$m" "$modules_dir/$m"
> +      done
> +      echo '${builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions)}' \

I think this attrset should be in `passthru` of the discord package in order to inspect it during reviews.
