From: "ShyAssassin" <ShyAssassin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrcx: 2025.08.17 -> 2025.09.10
Date: Thu, 11 Sep 2025 06:35:59 +0000
Message-ID: <441739.rc2338870417@nixpkgs.nixlore.dev>
In-Reply-To: <441739.rc2338052076@nixpkgs.nixlore.dev>
References: <441739@nixpkgs.nixlore.dev> <441739.rc2338052076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441739#discussion_r2338870417
X-GitHub-Login: ShyAssassin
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

i saw this rename script was added to vrcx's package.json as a post build thing and added it here without thinking too much about it, but yea this isnt needed for the nix build, i will go ahead and remove it
