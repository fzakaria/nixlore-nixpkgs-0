From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] contract: fileSecrets
Date: Tue, 27 Oct 2026 17:08:29 +0000
Message-ID: <569488.rc4391772885@nixpkgs.nixlore.dev>
In-Reply-To: <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
References: <569488@nixpkgs.nixlore.dev> <569488.patch.9740488732ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569488#discussion_r4391772885
X-GitHub-Login: KiaraGrouwstra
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

what if we pulled apart e.g. `sessionStoreKeyFile` vs `sessionStoreKey` such that the existing option can retain its path type, allowing it to be used in the same way as before?

(let's say we split things up like that, what would that mean for option `passwordFile`, which used to have type `nullOr path`? i guess that could maybe still work, except we would no longer be able to default it to the contract, but should instead perhaps keep the `null` default?)
