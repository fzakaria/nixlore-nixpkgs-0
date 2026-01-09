From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Fri, 09 Jan 2026 18:16:10 +0000
Message-ID: <478194.rc2677157388@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2677089145@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2677089145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2677157388
X-GitHub-Login: Samasaur1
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

Nice catch!
