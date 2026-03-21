From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeroclaw: add nixos module
Date: Sat, 21 Mar 2026 16:31:59 +0000
Message-ID: <500045.rc2969779967@nixpkgs.nixlore.dev>
In-Reply-To: <500045.patch.522df29ff923@nixpkgs.nixlore.dev>
References: <500045@nixpkgs.nixlore.dev> <500045.patch.522df29ff923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500045#discussion_r2969779967
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/zeroclaw.nix b/nixos/modules/services/misc/zeroclaw.nix
> @@ -0,0 +1,359 @@
> [...]
> +      '';
> +    };
> +
> +    agents = mkOption {
> +      type = types.attrsOf (
> +        types.submodule {
> +          options.apiKeyFile = mkOption {
> +            type = types.nullOr types.path;

Giving this a `path` type means that the API key will be copied to the store. Wouldn't it be better to use `string` instead ?
