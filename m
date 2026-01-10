From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartmontools: update drivedb; move to github; support auto updates
Date: Sat, 10 Jan 2026 01:32:15 +0000
Message-ID: <478194.rc2678118692@nixpkgs.nixlore.dev>
In-Reply-To: <478194.rc2677378237@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev> <478194.rc2677378237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194#discussion_r2678118692
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
> @@ -54,6 +54,39 @@ stdenv.mkDerivation rec {
> [...]
> +        };
> +      };
> +    in
> +    src;
> +
> +  passthru.updateScript = writeShellScript "update-smartmontools" ''
> +    # Update smartmontools
> +    ${lib.getExe nix-update} --version-regex 'RELEASE_(\d+)_(\d+)(?:_(\d+))?'

It seems to pick it up from the environment when set (which is done by `maintainers/scripts/update.nix`) but no harm in doing so explicitly, especially to allow running the update script by itself.
