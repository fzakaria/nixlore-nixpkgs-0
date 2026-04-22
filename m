From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kmscon: 9.3.3 -> 9.3.4, nixos/kmscon: remove dependency on agetty
Date: Wed, 22 Apr 2026 17:39:01 +0000
Message-ID: <508807.rc3125830631@nixpkgs.nixlore.dev>
In-Reply-To: <508807.rc3125729485@nixpkgs.nixlore.dev>
References: <508807@nixpkgs.nixlore.dev> <508807.rc3125729485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508807#discussion_r3125830631
X-GitHub-Login: r-vdp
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

From the agetty manpage:

> 
> -o, --login-options login_options
>            Options and arguments that are passed to [login(1)](https://www.man7.org/linux/man-pages/man1/login.1.html). Where \u is
>            replaced by the login name. For example:
> 
>            --login-options '-h darkstar -- \u'
> 
>            See --autologin, --login-program and --remote.
