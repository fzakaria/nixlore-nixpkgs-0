From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Thu, 23 Jul 2026 23:53:22 +0000
Message-ID: <544377.rc3642086896@nixpkgs.nixlore.dev>
In-Reply-To: <544377.rc3626725513@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.rc3626725513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r3642086896
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -25,11 +25,12 @@ in
> [...]
>        pam.services.login.oo7.enable = true;
> +      pam.services.passwd.oo7.enable = true;
>  
>        wrappers.oo7-daemon = {
>          owner = "root";
>          group = "root";
> -        capabilities = "cap_ipc_lock=ep";
> +        capabilities = "cap_ipc_lock=+ep";

I tested using the preFixup but got the same result. And using systemctl cat to get the oo7-daemon.service file shows at the executable is pointing to the wrapper.
I also checked if the wrapped binary had the correct cap and it has it
