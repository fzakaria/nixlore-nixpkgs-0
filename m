From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: Allow multiple environment files
Date: Wed, 01 Oct 2025 12:39:10 +0000
Message-ID: <446345.rc2394429138@nixpkgs.nixlore.dev>
In-Reply-To: <446345.patch.e345fad13314@nixpkgs.nixlore.dev>
References: <446345@nixpkgs.nixlore.dev> <446345.patch.e345fad13314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446345#discussion_r2394429138
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -172,16 +172,17 @@ in
>      };
>  
>      environmentFile = lib.mkOption {
> -      type = with lib.types; nullOr path;
> +      type = with lib.types; nullOr (either path (listOf path));
>        default = null;

```suggestion
      default = [ ];
```
