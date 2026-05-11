From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Mon, 11 May 2026 13:26:34 +0000
Message-ID: <518860.rc3219250391@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3219250391
X-GitHub-Login: roberth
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

Does that mean they're removed from the default environment the process would otherwise get, or just not actively set by it?
I would expect many process managers not to support actual removal, so that may then necessitate a wrapper. That may be fine, because by breaking that barrier of having wrappers we get to improve compatibility in other options as well for near zero marginal cost.
