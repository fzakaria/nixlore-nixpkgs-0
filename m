From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pysdl3: allow update script to update docfiles
Date: Mon, 04 May 2026 13:45:37 +0000
Message-ID: <516273.rc3181974501@nixpkgs.nixlore.dev>
In-Reply-To: <516273.rc3180010507@nixpkgs.nixlore.dev>
References: <516273@nixpkgs.nixlore.dev> <516273.rc3180010507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516273#discussion_r3181974501
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix b/pkgs/development/python-modules/pysdl3/docfiles/darwin.nix
> @@ -0,0 +1,13 @@
> +{ stdenv, fetchurl }:
> +let
> +  version = "0.9.11b0";
> +in
> +stdenv.mkDerivation {
> +  pname = "Darwin-Docs.py";
> +  inherit version;
> +  # Needs to be accessible at ${attrPath}.src.url

It's from [here](https://github.com/NixOS/nixpkgs/blob/30a1b3b6ee48185e0170a5ce2f67be8ad629266c/pkgs/common-updater/scripts/list-git-tags#L44), in the script the updater calls to figure out whether an update has occurred.

You can override the `url` used to check for updates on the `passthru.updateScript`, but it still only updates the `src` attribute's `hash`, so there's no point here.

I'll ~~link it in the comment and~~ add a bit more context and explain the reasoning for structuring the derivations like they are.
