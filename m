From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: fix SIGHUP in certain flaky tests
Date: Mon, 02 Mar 2026 22:28:28 +0000
Message-ID: <495372.rc2874988422@nixpkgs.nixlore.dev>
In-Reply-To: <495372.rc2874968032@nixpkgs.nixlore.dev>
References: <495372@nixpkgs.nixlore.dev> <495372.rc2874968032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495372#discussion_r2874988422
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
> @@ -46,14 +46,20 @@ let
> [...]
>      hash = "sha256-FlNamt8LEANzZOLWEqrT2fTso6NElJztdNEvr0vVHSU=";
>    };
>  
> -  patches = [ ./fix-kill-doctest.patch ];
> +  patches = [
> +    ./fix-kill-doctest.patch
> +    # See https://redirect.github.com/NixOS/nixpkgs/pull/487081#issuecomment-3953615275,
> +    # https://redirect.github.com/NixOS/nixpkgs/issues/495290

I don't know why I did that tbh.
