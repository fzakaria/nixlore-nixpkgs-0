From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: 28.0.1 -> 30.0.0
Date: Mon, 19 Oct 2026 22:36:38 +0000
Message-ID: <575115.rc4319571408@nixpkgs.nixlore.dev>
In-Reply-To: <575115.patch.bbd1f4bdb4ea@nixpkgs.nixlore.dev>
References: <575115@nixpkgs.nixlore.dev> <575115.patch.bbd1f4bdb4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575115#discussion_r4319571408
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
> @@ -85,13 +86,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      passthru = {
> -        inherit sorobanProtocolHashes mainCargoDeps sorobanCargoDeps;
> -      };
> -      postBuild = ''
> +    # Every lockfile is built from one `.cargo/config.toml` at the source root.
> +    # fetchCargoVendor numbers git sources per lockfile (NixOS/nixpkgs#387337),
> +    # so a `symlinkJoin` of the vendor directories drops all but the first
> +    # config and lets protocols that pin different revisions of one repository

IMO we should do fetcherVersion 2 that does that, but something for another PR.
