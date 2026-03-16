From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/virtualbox-guest: Limit access to /dev/vboxuser
Date: Mon, 16 Mar 2026 15:05:49 +0000
Message-ID: <470050.rc2940971399@nixpkgs.nixlore.dev>
In-Reply-To: <470050.rc2640863533@nixpkgs.nixlore.dev>
References: <470050@nixpkgs.nixlore.dev> <470050.rc2640863533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470050#discussion_r2940971399
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -131,10 +131,12 @@ in
>            serviceConfig.ExecStart = "@${kernel.virtualboxGuestAdditions}/bin/VBoxService VBoxService --foreground";
>          };
>  
> +        users.groups.vboxuser = { };

I've renamed the group to `vboxuserdev`. I think that should differ enough?

I don't have specific cases in my mind, but that doesn't mean that they don't exist. Some people might have one. So, adding a group doesn't cost us anything.
