From: "mjm" <mjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostunnel: 1.8.4 -> 1.10.0
Date: Mon, 15 Jun 2026 21:36:49 +0000
Message-ID: <528177.rc3416717710@nixpkgs.nixlore.dev>
In-Reply-To: <528177.rc3416564359@nixpkgs.nixlore.dev>
References: <528177@nixpkgs.nixlore.dev> <528177.rc3416564359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528177#discussion_r3416717710
X-GitHub-Login: mjm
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

if someone wants to do that, i think it would be fine for another PR.

lack of landlock is not a regression here, since the version in nixpkgs currently did not enable them by default. so this is simply preserving the existing behavior.
