From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/modules: remove with lib
Date: Wed, 22 Oct 2025 15:56:29 +0000
Message-ID: <446700.rc2452580887@nixpkgs.nixlore.dev>
In-Reply-To: <446700.rc2452128262@nixpkgs.nixlore.dev>
References: <446700@nixpkgs.nixlore.dev> <446700.rc2452128262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446700#discussion_r2452580887
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/postgrey.nix b/nixos/modules/services/mail/postgrey.nix
> @@ -203,15 +203,15 @@ in
> [...]
>        in
>        {
>          description = "Postfix Greylisting Service";
>          wantedBy = [ "multi-user.target" ];
>          before = [ "postfix.service" ];
>          preStart = ''
> -          mkdir -p /var/postgrey
> +          lib.mkdir -p /var/postgrey

Oh my, well that's embarrassing. Will fix that in a moment
