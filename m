From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anytype: 0.54.11 -> 0.55.5
Date: Mon, 08 Jun 2026 23:05:07 +0000
Message-ID: <520906.rc3376843310@nixpkgs.nixlore.dev>
In-Reply-To: <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
References: <520906@nixpkgs.nixlore.dev> <520906.patch.2684678b1ebb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520906#discussion_r3376843310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -60,26 +120,53 @@ buildNpmPackage (finalAttrs: {
> [...]
> +    # Trying to build in temp dir, will not work due to the keytar calling the node -p require('node-addon-api').include_dir
> +    # but building inside the node_modules/keytar will find the ../node-addon-api automatically
> +    chmod -R u+w node_modules/keytar node_modules/node-addon-api
> +    pushd node_modules/keytar
> +    HOME=$(mktemp -d) node-gyp rebuild --nodedir=${electron.headers}
> +    popd
> +
> +    sed -i "s%/usr/bin/env%${coreutils}/bin/env%" scripts/generate-protos.sh

Please use substituteInPlace with --replace-fail
