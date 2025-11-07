From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] check-meta: init packageType
Date: Fri, 07 Nov 2025 20:29:26 +0000
Message-ID: <459543.rc2505380934@nixpkgs.nixlore.dev>
In-Reply-To: <459543.rc2505301041@nixpkgs.nixlore.dev>
References: <459543@nixpkgs.nixlore.dev> <459543.rc2505301041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459543#discussion_r2505380934
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -659,6 +663,9 @@ let
>        # or nix-env complains: https://github.com/NixOS/nix/blob/2.18.8/src/nix-env/nix-env.cc#L963
>        ${if maintainersPosition == null then null else "maintainersPosition"} = maintainersPosition;
>        ${if teamsPosition == null then null else "teamsPosition"} = teamsPosition;
> +
> +      # Default to an application since most packages are applications
> +      type = [ packageTypes.application ];

Hmm, makes sense.
