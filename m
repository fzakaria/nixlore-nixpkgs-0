From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: fetch distros at build time
Date: Fri, 17 Apr 2026 23:18:51 +0000
Message-ID: <507728.rc3103814405@nixpkgs.nixlore.dev>
In-Reply-To: <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
References: <507728@nixpkgs.nixlore.dev> <507728.patch.c153f6b738fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507728#discussion_r3103814405
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
> @@ -178,15 +150,113 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        for m in ${lib.concatStringsSep " " (lib.attrNames moduleSrcs)}; do
> +          ln -sfn "$store_modules/$m" "$modules_dir/$m"
> +        done
> +        echo '${builtins.toJSON (lib.mapAttrs (_: mod: { installedVersion = mod; }) moduleVersions)}' \
> +          > "$modules_dir/installed.json"
> +      fi
> +    ''
> +  );

Remove the `lib.optionalAttrs`, `stageModules` is only used if `isDistro`.

(If it wasn't, `lib.optionalAttrs` would be incorrect as an empty attrset cannot coerce to a string.)
