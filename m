From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/network-interfaces: allow setting virtualOwner to null
Date: Wed, 14 Jan 2026 07:09:29 +0000
Message-ID: <479944.rc2689219086@nixpkgs.nixlore.dev>
In-Reply-To: <479944.patch.17256403d085@nixpkgs.nixlore.dev>
References: <479944@nixpkgs.nixlore.dev> <479944.patch.17256403d085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479944#discussion_r2689219086
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -348,9 +348,10 @@ let
>  
>          virtualOwner = mkOption {
>            default = "root";
> -          type = types.str;
> +          type = types.nullOr types.str;
>            description = ''
>              In case of a virtual device, the user who owns it.
> +            null will not set owner.

```suggestion
            `null` will not set owner, allowing access to any user. 
```
