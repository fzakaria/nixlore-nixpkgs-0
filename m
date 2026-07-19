From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/headscale: deprecate `settings.ephemeral_node_inactivity_timeout`
Date: Sun, 19 Jul 2026 23:38:32 +0000
Message-ID: <540175.rc3611577160@nixpkgs.nixlore.dev>
In-Reply-To: <540175.patch.88db3956dd19@nixpkgs.nixlore.dev>
References: <540175@nixpkgs.nixlore.dev> <540175.patch.88db3956dd19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540175#discussion_r3611577160
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/headscale.nix b/nixos/modules/services/networking/headscale.nix
> @@ -609,10 +609,23 @@ in
> [...]
> -      [ "services" "headscale" "ephemeralNodeInactivityTimeout" ]
> -      [ "services" "headscale" "settings" "ephemeral_node_inactivity_timeout" ]
> -    )
> +    (mkRenamedOptionModuleWith {
> +      from = [
> +        "services"
> +        "headscale"
> +        "settings"

Could it be that this is not working with freeform settings?

Because I get the same error.
