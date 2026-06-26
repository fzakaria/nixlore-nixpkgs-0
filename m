From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modular-services: add portable `process.environment`
Date: Fri, 26 Jun 2026 15:10:22 +0000
Message-ID: <518860.rc3482289445@nixpkgs.nixlore.dev>
In-Reply-To: <518860.patch.608690995f21@nixpkgs.nixlore.dev>
References: <518860@nixpkgs.nixlore.dev> <518860.patch.608690995f21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518860#discussion_r3482289445
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/services/service.nix b/lib/services/service.nix
> @@ -49,6 +49,31 @@ in
> [...]
>        };
> +      environment = lib.mkOption {
> +        type = types.attrsOf (
> +          types.nullOr (
> +            types.oneOf [
> +              types.str
> +              types.path
> +              types.package

`coercedTo (either path package) (x: "${x}") str` would be better, because then we can't have different interpretations of e.g. those types. (e.g. `toString` which doesn't carry string context on path values)
Leaving that open could lead to subtle bugs in other service manager integrations.
