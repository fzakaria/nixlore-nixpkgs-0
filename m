From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Thu, 30 Jul 2026 01:19:32 +0000
Message-ID: <546940.rc3679195735@nixpkgs.nixlore.dev>
In-Reply-To: <546940.rc3676648996@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.rc3676648996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3679195735
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/unwrapped.nix b/pkgs/by-name/po/poetry/unwrapped.nix
> @@ -45,6 +46,17 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  patches = [
> +    # since virtualenv update to 21.6.1 the poetry tests do not pass.
> +    # This should be removed once the upstream PR is merged and released.
> +    # See : https://github.com/python-poetry/poetry/pull/10994
> +    (fetchpatch {
> +      url = "https://github.com/python-poetry/poetry/commit/b4c400f6a6d7faa201be28cee514a8db9a39e91e.patch";

I prefer to point to commits that cannot be force-pushed in general (this is less important there because the PR is now merged and closed)
