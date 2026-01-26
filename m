From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphest: init at 1.8.2-unstable-2026-01-21
Date: Mon, 26 Jan 2026 20:56:15 +0000
Message-ID: <444217.rc2729222851@nixpkgs.nixlore.dev>
In-Reply-To: <444217.rc2725539844@nixpkgs.nixlore.dev>
References: <444217@nixpkgs.nixlore.dev> <444217.rc2725539844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444217#discussion_r2729222851
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphest/package.nix b/pkgs/by-name/gr/graphest/package.nix
> @@ -0,0 +1,226 @@
> [...]
> +  blas,
> +  openblas,
> +  darwin,
> +}:
> +
> +let
> +  # The dependencies of graphest-fftw-sys and graphest-arb-sys need to be static.
> +  # Use this instead of pkgsStatic because pkgsStatic.flint build fails.

`pkgsStatic.flint` failed to build back when I initially opened this PR. I remember the problem was that `--disable-shared` was used by `pkgsStatic`, but the configure script only recognized `--enable-static`. Right now it seems to have no problem to build in the current master branch. I am now switching to `pkgsStatic.flint`. It also curiously slightly affects which tests are failing.
