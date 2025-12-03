From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich-kiosk: init module
Date: Wed, 03 Dec 2025 03:19:01 +0000
Message-ID: <451977.rc2583487547@nixpkgs.nixlore.dev>
In-Reply-To: <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
References: <451977@nixpkgs.nixlore.dev> <451977.patch.a0f178530d93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451977#discussion_r2583487547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-kiosk.nix b/nixos/modules/services/web-apps/immich-kiosk.nix
> @@ -0,0 +1,138 @@
> [...]
> +    settings = lib.mkOption {
> +      type = lib.types.nullOr (
> +        lib.types.submodule {
> +          freeformType = format.type;
> +          options = {
> +            immich_url = lib.mkOption {
> +              type = lib.types.str;
> +              default = lib.attrByPath [ "services" "immich" "settings" "server" "externalDomain" ] "" config;

```suggestion
              default = config.services.immich.settings.server.externalDomain;
```
should be enough. It's not good to default to `""` because that won't throw an error if it's unset because it's still of type `str`.
