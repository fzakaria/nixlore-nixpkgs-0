From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] various: lib usage improvements - prefer more specialized functions over folds
Date: Sun, 18 Jan 2026 12:46:01 +0000
Message-ID: <455792.rc2702386352@nixpkgs.nixlore.dev>
In-Reply-To: <455792.patch.585aded0ba07@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev> <455792.patch.585aded0ba07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792#discussion_r2702386352
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -120,7 +120,7 @@ let
>      '';
>    };
>  
> -  mailOption = lib.optionalString (lib.foldr (n: a: a || (n.mail or false) != false) false (
> +  mailOption = lib.optionalString (lib.any (n: n.mail or true) (

This will set `mailOption = true` where there's no `mail` attribute:

```console
nix-repl> lib.foldr (n: a: a || (n.mail or false) != false) false [ {} ]               
false

nix-repl> lib.any (n: n.mail or true) [ {} ]                             
true
```
