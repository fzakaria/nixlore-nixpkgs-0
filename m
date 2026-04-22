From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Wed, 22 Apr 2026 14:17:23 +0000
Message-ID: <508807.rc3124603147@nixpkgs.nixlore.dev>
In-Reply-To: <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev> <508807.patch.54f2c962004d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#discussion_r3124603147
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -25,50 +25,29 @@ let
>      text = cfg.extraConfig;
>    };
>  
> -  baseLoginOptions = "-p -- \\u";
> +  baseLoginOptions =
> +    "-p" + (if gettyCfg.loginOptions != null then " " + gettyCfg.loginOptions else "");

```suggestion
    "-p" + lib.optionalString (gettyCfg.loginOptions != null) (" " + gettyCfg.loginOptions);
```
