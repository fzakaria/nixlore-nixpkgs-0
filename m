From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/oo7: module improvements
Date: Wed, 22 Jul 2026 01:47:54 +0000
Message-ID: <544377.rc3626844471@nixpkgs.nixlore.dev>
In-Reply-To: <544377.rc3626725513@nixpkgs.nixlore.dev>
References: <544377@nixpkgs.nixlore.dev> <544377.rc3626725513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544377#discussion_r3626844471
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

Yeah, you're right, I just tested in a vm and I get the same result.
I think the actual problem to why the daemon is running without the capability is because the systemd service is still executin the binary in `${pkgs.oo7-dameon}`
https://github.com/user-attachments/assets/6525352f-15e0-4cf2-8c83-97c3901e1e54
