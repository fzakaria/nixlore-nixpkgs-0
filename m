From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Contracts rfc functions
Date: Sat, 14 Mar 2026 23:09:20 +0000
Message-ID: <485453.rc2935956763@nixpkgs.nixlore.dev>
In-Reply-To: <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev> <485453.patch.ab72ed6346c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453#discussion_r2935956763
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/contracts/secrets.nix b/lib/contracts/secrets.nix
> @@ -0,0 +1,97 @@
> +{ lib }:
> +let
> +  inherit (lib) mkOption;
> +  inherit (lib.types) listOf submodule str;
> +in
> +{
> +  mkConsumerOptions =

these `mk*Options` functions seem like a clunky way of merging option types.
as an additional data point in this space, i [tried an approach to this](https://github.com/ibizaman/nixpkgs/compare/contract-secrets...KiaraGrouwstra:contracts-secret-generated) that abstracts over (potentially nested) attributes as well as over types of info to put in (`default`, `defaultText`, ...).
i suppose ideally, since using and perhaps declaring options for secrets are fairly common operations, it might make sense to try and look for a somewhat terse approach to this.
i dunno if this is the right way, but maybe it'll help give some ideas at least.
