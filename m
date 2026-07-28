From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: introduce option to use `nom`
Date: Tue, 28 Jul 2026 12:46:48 +0000
Message-ID: <546382.rc3665595580@nixpkgs.nixlore.dev>
In-Reply-To: <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
References: <546382@nixpkgs.nixlore.dev> <546382.patch.10ec429b4c1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546382#discussion_r3665595580
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -81,9 +95,9 @@ def build_flake(
>      Returns the built attribute as path.
>      """
>      run_args = [
> -        "nix",
> -        *FLAKE_FLAGS,
> +        "nom" if ambient_nom_available_as("nom") else "nix",

That is IMO the wrong layer, we should have a `use_nom` parameter and decide if we are going to use `nom` or not at the caller (i.e., `service.py`).
