From: "nadir-ishiguro" <nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcloud: 1.14.18 -> 2.0.3
Date: Sat, 21 Feb 2026 14:07:43 +0000
Message-ID: <492761.rc2836215916@nixpkgs.nixlore.dev>
In-Reply-To: <492761.patch.afa5b77acea5@nixpkgs.nixlore.dev>
References: <492761@nixpkgs.nixlore.dev> <492761.patch.afa5b77acea5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492761#discussion_r2836215916
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
> @@ -83,12 +84,17 @@ stdenv.mkDerivation {
> [...]
> +    # Remove AppImage runner, users are not supposed to use it - `pcloud` binary
> +    # itself is the correct entrypoint
>      rm app/AppRun
>  
> -    # Adjust directory structure, so that the `.desktop` etc. files are
> -    # properly detected
> +    # Remove random stuff that causes patchelf to complain about missing deps
> +    # (that are not, in fact, missing, because those files don't executed in the

don't *get* executed
