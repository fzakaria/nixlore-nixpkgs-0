From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Wed, 29 Jul 2026 10:43:06 +0000
Message-ID: <546126.rc3673396529@nixpkgs.nixlore.dev>
In-Reply-To: <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev> <546126.patch.0d6d1e535f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3673396529
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
> @@ -74,6 +76,16 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-TLTlo9yMte7HUciiPIuhn2H5be3AzQfSruawyOLPa6Q=";
>    };
>  
> +  patches = [
> +    # Backports Darwin crash fix from upstream
> +    # https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1743
> +    (fetchpatch2 {

FYI, Git forges’ `.patch` endpoints are not fully stable (the hash length in `index 329a9a3f2..ef3922829 100644` lines can increase) so you need to use `fetchpatch` which strips them.

On GitHub you can append `?full_index=1` to the URL to make the patch use the full length hashes to fix it but unfortunately, there does not seem to have a similar option for GitLab.

`fetchpatch2` intentionally keeps the git metadata lines since file renames or something will not work without them but that is not needed here.
