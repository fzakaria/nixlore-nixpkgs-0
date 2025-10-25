From: "Sirius902" <Sirius902@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: fix build with Qt 6.10
Date: Sat, 25 Oct 2025 23:12:30 +0000
Message-ID: <455600.rc2463120738@nixpkgs.nixlore.dev>
In-Reply-To: <455600.rc2463119833@nixpkgs.nixlore.dev>
References: <455600@nixpkgs.nixlore.dev> <455600.rc2463119833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455600#discussion_r2463120738
X-GitHub-Login: Sirius902
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openmw/package.nix b/pkgs/by-name/op/openmw/package.nix
> @@ -85,6 +85,12 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-Eyjn3jPpo0d7XENg0Ea/3MN60lZBSUAMkz1UtTiIP80=";
>    };
>  
> +  patches = [
> +    # https://gitlab.com/OpenMW/openmw/-/merge_requests/4941

Nope, the patch does not apply cleanly to this version of OpenMW since they removed Qt 5 support upstream. I had to modify the patch a bit to backport it.
