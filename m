From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: 1.8.4 -> 1.10.0
Date: Wed, 17 Jun 2026 18:50:46 +0000
Message-ID: <528177.rc3430693906@nixpkgs.nixlore.dev>
In-Reply-To: <528177.rc3416564359@nixpkgs.nixlore.dev>
References: <528177@nixpkgs.nixlore.dev> <528177.rc3416564359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528177#discussion_r3430693906
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ghostunnel.nix b/nixos/modules/services/networking/ghostunnel.nix
> @@ -192,7 +196,12 @@ let
> [...]
>            };
>            script = concatStringsSep " " (
> -            [ "${mainCfg.package}/bin/ghostunnel" ]
> +            [
> +              "${mainCfg.package}/bin/ghostunnel"
> +              # ghostunnel's landlock rules don't like reading the CA certs from /etc
> +              # because they are links to /nix/store, which isn't part of its rules
> +              "--disable-landlock"

ah ok it was added in 1.9.0
