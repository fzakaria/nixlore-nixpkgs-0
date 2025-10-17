From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Fri, 17 Oct 2025 13:19:22 +0000
Message-ID: <449896.rc2440009854@nixpkgs.nixlore.dev>
In-Reply-To: <449896.rc2422367926@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.rc2422367926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2440009854
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6,7 +6,13 @@
> [...]
> -self: super: with self; {
> +self: super:
> +with self;
> +
> +# Import packages from by-name structure
> +(import ./by-name-overlay.nix ../development/python-modules/by-name self super)
> +
> +// {

Also note that we already have IIRC `tclPackages` which uses by-name without support in nixpkgs-vet for it.
