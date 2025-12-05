From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oci-containers: change imageFile option type
Date: Fri, 05 Dec 2025 12:43:50 +0000
Message-ID: <467928.rc2592576279@nixpkgs.nixlore.dev>
In-Reply-To: <467928.patch.8e7bfe4efd93@nixpkgs.nixlore.dev>
References: <467928@nixpkgs.nixlore.dev> <467928.patch.8e7bfe4efd93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467928#discussion_r2592576279
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -30,7 +30,7 @@ let
>          };
>  
>          imageFile = mkOption {
> -          type = with types; nullOr package;
> +          type = with types; nullOr pathInStore;

```
nix-repl> lib.types.pathInStore.check "/nix/store/fqyqwsw82v7jr6ncgrrg7cama5sl577r-source/lib/types.nix"
true
```

I was also surprised to find that it allowed arbitrary store paths without a string context, which meant they could become meaningless at any time. @ncfavier @jfly @infinisil Could you explain if this is desired?
