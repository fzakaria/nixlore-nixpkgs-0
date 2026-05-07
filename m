From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] discord: use distro layout for stable and Darwin
Date: Thu, 07 May 2026 00:05:58 +0000
Message-ID: <515876.rc3198231168@nixpkgs.nixlore.dev>
In-Reply-To: <515876.patch.2a82a95464b9@nixpkgs.nixlore.dev>
References: <515876@nixpkgs.nixlore.dev> <515876.patch.2a82a95464b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515876#discussion_r3198231168
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/darwin.nix b/pkgs/applications/networking/instant-messengers/discord/darwin.nix
> @@ -34,7 +35,45 @@ let
> [...]
> +      mkdir -p "$modules_dir"
> +      for m in ${lib.concatStringsSep " " (lib.attrNames moduleSrcs)}; do
> +        ln -sfn "$store_modules/$m" "$modules_dir/$m"
> +      done
> +      echo '${builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions)}' \
> +        > "$modules_dir/installed.json"
> +    fi
> +  '';

Darwin still defaults to the legacy module updater path, which only adds the per-user `<version>/modules` directory to Node's module search path

The distro modules are stored in the Nix store, so this stages symlinks plus `installed.json` there to make Discord load the pinned modules instead of bootstrapping them at runtime
