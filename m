From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages: migrate to by-name
Date: Sun, 12 Oct 2025 12:36:19 +0000
Message-ID: <449896.rc2423861742@nixpkgs.nixlore.dev>
In-Reply-To: <449896.rc2422367926@nixpkgs.nixlore.dev>
References: <449896@nixpkgs.nixlore.dev> <449896.rc2422367926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449896#discussion_r2423861742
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

Do we strictly need to do one before the other, though?

As long as we don't rely on this for the merge-bot, we should be good, even when support in nixpkgs-vet is added later.
