From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Thu, 12 Nov 2026 21:53:05 +0000
Message-ID: <569488.rc4556828020@nixpkgs.nixlore.dev>
In-Reply-To: <569488.rc4391772885@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.rc4391772885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4556828020
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/stash.nix b/nixos/modules/services/web-apps/stash.nix
> @@ -431,12 +474,12 @@ in
> [...]
> -        type = types.path;
> +      jwtSecretKey = mkOption {
> +        type = secretOptionType;
>          description = "Path to file containing a secret used to sign JWT tokens.";
>        };
> -      sessionStoreKeyFile = mkOption {
> -        type = types.path;
> +      sessionStoreKey = mkOption {

Could we have the type be `types.nullOr (types.either path secretContractType)`? This + a `mkRenamedOption` could be the best way to introduce this contract.
