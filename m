From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Mon, 05 Jan 2026 20:01:58 +0000
Message-ID: <476593.rc2662653865@nixpkgs.nixlore.dev>
In-Reply-To: <476593.patch.0bdefdd1ee44@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev> <476593.patch.0bdefdd1ee44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2662653865
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -456,6 +456,28 @@ rec {
> [...]
> +            inherit system;
> +            modules = [
> +              configuration
> +              versionModule
> +              ./maintainers/scripts/cygwin/system.nix
> +              ./maintainers/scripts/cygwin/tarball.nix
> +            ];
> +          }).config.system.cygwin.tarball

`config.system.cygwin` is where I put things for now, because `config.system.build` is read-only, and I couldn't find a clean way to replace `toplevel` etc.
