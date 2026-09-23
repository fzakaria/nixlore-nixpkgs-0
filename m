From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dependency-track: 4.14.4 -> 5.1.1
Date: Wed, 23 Sep 2026 12:42:03 +0000
Message-ID: <532670.rc4082517673@nixpkgs.nixlore.dev>
In-Reply-To: <532670.patch.c364fa0aaaa4@nixpkgs.nixlore.dev>
References: <532670@nixpkgs.nixlore.dev> <532670.patch.c364fa0aaaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532670#discussion_r4082517673
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dependency-track.nix b/nixos/modules/services/web-apps/dependency-track.nix
> @@ -49,6 +49,67 @@ let
> [...]
> +    # (lib.mkRenamedOptionModule
> +    #   [ "services" "dependency-track" "settings" "alpine.oidc.user.provisioning" ]
> +    #   [ "services" "dependency-track" "settings" "dt.oidc.user-provisioning" ]
> +    # )
> +    # (lib.mkRenamedOptionModule
> +    #   [ "services" "dependency-track" "settings" "alpine.oidc.user.provisioning" ]
> +    #   [ "services" "dependency-track" "settings" "dt.oidc.user-provisioning" ]
> +    # )

Uncommenting this will result in an eval failure `mkRenamedOptionModule` can't handle list elements with `.`.
