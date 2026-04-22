From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Wed, 22 Apr 2026 17:44:08 +0000
Message-ID: <508807.rc3125857774@nixpkgs.nixlore.dev>
In-Reply-To: <508807.rc3125729485@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev> <508807.rc3125729485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#discussion_r3125857774
X-GitHub-Login: ccicnce113424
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
> +    "-p" + lib.optionalString (gettyCfg.loginOptions != null) (" " + gettyCfg.loginOptions);

I will remove this concatenation and restore the assertion.
The `-p` flag is required; this is the default behavior of kmscon. See https://github.com/kmscon/kmscon/blob/v9.3.4/src/kmscon_conf.c#L310
