From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: use finalAttrs.src for all immich derivations
Date: Tue, 11 Nov 2025 15:00:21 +0000
Message-ID: <460603.rc2514566349@nixpkgs.nixlore.dev>
In-Reply-To: <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
References: <460603@nixpkgs.nixlore.dev> <460603.patch.70b94cbb0b99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460603#discussion_r2514566349
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -254,11 +261,13 @@ stdenv.mkDerivation {
>        inherit (nixosTests) immich immich-vectorchord-migration immich-vectorchord-reindex;
>      };
>  
> -    machine-learning = immich-machine-learning;
> +    machine-learning = immich-machine-learning.override {
> +      immich = finalAttrs.finalPackage;
> +    };
> +    src = finalAttrs.src;

```suggestion
```
