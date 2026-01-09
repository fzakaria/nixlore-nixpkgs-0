From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 17:50:51 +0000
Message-ID: <478194.rc2677089145@nixpkgs.nixlore.dev>
In-Reply-To: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677089145
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,35 @@ stdenv.mkDerivation rec {
> [...]
> +
> +  passthru.updateScript = writeShellScript "update-smartmontools" ''
> +    # Update smartmontools
> +    ${lib.getExe nix-update} --version-regex 'RELEASE_(\d+)_(\d+)(?:_(\d+))?'
> +
> +    # Update drivedb.h
> +    version=$(nix-instantiate --eval --raw --attr "$UPDATE_NIX_ATTR_PATH.version" | sed 's/\./_/g')
> +    branch="origin/RELEASE_''${version}_DRIVEDB"

Just realised, this is the same pattern as your `src.tag`. So we can avoid the `sed`:


```suggestion
    branch="origin/$(nix-instantiate --eval --raw --attr "$UPDATE_NIX_ATTR_PATH.src.tag")_DRIVEDB"
```
