From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Wed, 20 May 2026 12:36:05 +0000
Message-ID: <518860.rc3273938653@nixpkgs.nixlore.dev>
In-Reply-To: <518860.rc3219250391@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.rc3219250391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3273938653
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -46,7 +46,29 @@ in
> [...]
> +      environment = lib.mkOption {
> +        type = types.attrsOf (types.nullOr (types.oneOf [ types.str types.path types.package ]));
> +        default = { };
> +        example = lib.literalExpression ''{ FOO = "bar"; PATH = null; }'';
> +        description = ''
> +          Environment variables passed verbatim to the service process by the
> +          service manager. Entries set to `null` are unset (matching the NixOS
> +          systemd `environment` semantics).

i tried a systemd-specific solution now, tho that maybe wouldn't solve the general case just yet
