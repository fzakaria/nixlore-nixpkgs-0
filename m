From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ArchiSteamFarm: add runHook to installPhase
Date: Sat, 30 Aug 2025 20:05:42 +0000
Message-ID: <437576.rc2312086102@nixpkgs.nixlore.dev>
In-Reply-To: <437576.rc2305261078@nixpkgs.nixlore.dev>
References: <437576@nixpkgs.nixlore.dev> <437576.rc2305261078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437576#discussion_r2312086102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ArchiSteamFarm/default.nix b/pkgs/applications/misc/ArchiSteamFarm/default.nix
> @@ -64,6 +64,8 @@ buildDotnetModule rec {
>    doCheck = true;
>  
>    installPhase = ''
> +    runHook preInstall
> +
>      dotnetProjectFiles=(ArchiSteamFarm)
>  
>      # A mutable path, with this directory tree must be set. By default, this would point at the nix store causing errors.

> This seems like a lot of boilerplate, and I can't seem to find any similar examples.

pip/python installPhase is also doing that https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/hooks/pip-install-hook.sh, so it may not be the worst idea?
