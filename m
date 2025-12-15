From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Limit access to /dev/vboxuser
Date: Mon, 15 Dec 2025 00:54:56 +0000
Message-ID: <470050.rc2617658206@nixpkgs.nixlore.dev>
In-Reply-To: <470050.rc2616408382@nixpkgs.nixlore.dev>
References: <470050@nixpkgs.nixlore.dev> <470050.rc2616408382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470050#discussion_r2617658206
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -131,10 +131,12 @@ in
> [...]
>  
> +        users.groups.vboxuser = { };
> +
>          services.udev.extraRules = ''
>            # /dev/vboxuser is necessary for VBoxClient to work.  Maybe we
>            # should restrict this to logged-in users.
> -          KERNEL=="vboxuser",  OWNER="root", GROUP="root", MODE="0666"
> +          KERNEL=="vboxuser",  OWNER="root", GROUP="vboxuser", MODE="0660", TAG+="uaccess"

Combined both commits and added a proper commit message. Marking as resolved.
