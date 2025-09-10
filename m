From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Wed, 10 Sep 2025 22:31:02 +0000
Message-ID: <441739.rc2338052076@nixpkgs.nixlore.dev>
In-Reply-To: <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.patch.d002365bdacb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338052076
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
> @@ -61,21 +61,23 @@ buildNpmPackage {
> [...]
> -    node src-electron/patch-package-version.js
> +    node ./src-electron/patch-package-version.js
>      npm exec electron-builder -- --dir \
>        -c.electronDist=${electron.dist} \
>        -c.electronVersion=${electron.version}
> -    node src-electron/patch-node-api-dotnet.js
> +    node ./src-electron/patch-node-api-dotnet.js
> +    node ./src-electron/rename-builds.js

Isn't `rename-builds.js` simply for renaming the built AppImage? We don't build the AppImage so I would think this script does nothing.
