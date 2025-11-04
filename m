From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/clickhouse: allow configuring with Nix attribute set
Date: Tue, 04 Nov 2025 20:33:34 +0000
Message-ID: <458319.rc2491971939@nixpkgs.nixlore.dev>
In-Reply-To: <458319.patch.ddac798a5a8c@nixpkgs.nixlore.dev>
References: <458319@nixpkgs.nixlore.dev> <458319.patch.ddac798a5a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458319#discussion_r2491971939
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/clickhouse.nix b/nixos/modules/services/databases/clickhouse.nix
> @@ -17,7 +23,86 @@ in
> [...]
> +        example = lib.literalExpression ''
> +          {
> +            profiles = {};
> +
> +            users = {
> +              default = {
> +                profile = "default";
> +                password = "verysecret";

Eval-time secrets is an anti-pattern, maybe something like this with a `environmentFile` option instead?

```suggestion
                password."@from_env" = "CLICKHOUSE_PASSWORD";
```
