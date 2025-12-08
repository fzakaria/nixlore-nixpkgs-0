From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] knot-resolver_6: various fixes and improvements (see individual commits)
Date: Mon, 08 Dec 2025 01:37:15 +0000
Message-ID: <468844.rc2596803179@nixpkgs.nixlore.dev>
In-Reply-To: <468844.patch.dd6ed2194e42@nixpkgs.nixlore.dev>
References: <468844@nixpkgs.nixlore.dev> <468844.patch.dd6ed2194e42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468844#discussion_r2596803179
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
> @@ -137,6 +137,10 @@ let
>        meson test --print-errorlogs --no-suite snowflake
>      '';
>  
> +    passthru = {
> +      unwrapped = finalAttrs.finalPackage;

This is only required to avoid any logic in the manager package.
