From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyspray: init at 1.0-rc11
Date: Wed, 10 Dec 2025 23:37:52 +0000
Message-ID: <467777.rc2608577988@nixpkgs.nixlore.dev>
In-Reply-To: <467777.patch.67b548ba14b2@nixpkgs.nixlore.dev>
References: <467777@nixpkgs.nixlore.dev> <467777.patch.67b548ba14b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467777#discussion_r2608577988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyspray/package.nix b/pkgs/by-name/fl/flyspray/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +assert lib.assertMsg (
> +  withPostgreSQL || withMariaDB
> +) "At least one Flyspray database driver required";
> +
> +# The src tarball has the dependencies vendored. Considering that there is
> +# no composer.lock & the composer.json has a Git dependency that requires
> +# authentication, the easier option is stdenv.mkDerivation vs.

I don't thin that dependency requires auth. It does not use a ssh style url. No lock file is an issue though.
