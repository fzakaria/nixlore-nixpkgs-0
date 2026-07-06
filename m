From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildFHSEnv, appimageTools: support finalAttrs
Date: Mon, 06 Jul 2026 20:29:40 +0000
Message-ID: <498806.rc3531868094@nixpkgs.nixlore.dev>
In-Reply-To: <498806.patch.2e8c34b71a62@nixpkgs.nixlore.dev>
References: <498806@nixpkgs.nixlore.dev> <498806.patch.2e8c34b71a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498806#discussion_r3531868094
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
> @@ -57,60 +59,55 @@ rec {
> [...]
> +        ...
> +      }:
>        defaultFhsEnvArgs
>        // {
>          targetPkgs = pkgs: [ appimage-exec ] ++ defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs pkgs;
>  
> -        runScript = "appimage-exec.sh -w ${src} --";
> +        runScript = "appimage-exec.sh -w ${contents} --";

should be finalAttrs.contents like before ;)
