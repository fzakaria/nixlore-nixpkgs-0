From: "YievCkim" <YievCkim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos/console:_Unable_to_type_=E2=82=AC_in_TTY?=
Date: Sat, 31 Jan 2026 15:09:43 +0000
Message-ID: <484191.c3828691030@nixpkgs.nixlore.dev>
In-Reply-To: <484191@nixpkgs.nixlore.dev>
References: <484191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484191#issuecomment-3828691030
X-GitHub-Login: YievCkim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried this.

It works after rebuilding, but stops working as soon as you restart.

> --- a/modules/nixos/localization.nix
> +++ b/modules/nixos/localization.nix
> @@ -18,6 +18,8 @@
>      LC_TIME = "de_DE.UTF-8";
>    };
> 
> -  console.keyMap = "de-latin1";
> +  # console.keyMap = "de-latin1";
> +  console.useXkbConfig = true;
> +  services.xserver.xkb.layout = "de";
>    console.font = "Lat2-Terminus16";
>  }
> 
> and it seems to work. Now `dumpkeys` output also seems to be different and contains
> 
> ```
> keycode  18 = +e              
> 	shift	keycode  18 = +E              
> 	altgr	keycode  18 = euro            
> 	shift	altgr	keycode  18 = euro            
> ```
> 
> Why is there a dependency on X for setting the TTY's keymap correctly?
